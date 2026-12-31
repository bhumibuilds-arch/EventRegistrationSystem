import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/session_helpers.dart';

/// Endpoint for organizer analytics, participant management, and ticket check-in.
class OrganizerEndpoint extends Endpoint {
  /// Returns aggregated dashboard statistics and recent registrations across
  /// the authenticated organizer's own events.
  Future<OrganizerDashboardStats> getDashboardStats(Session session) async {
    final organizer = await requireOrganizerProfile(session);
    final events = await Event.db.find(
      session,
      where: (t) => t.organizerId.equals(organizer.id!),
      orderBy: (t) => t.startTime,
    );

    final now = DateTime.now().toUtc();
    final publishedEvents =
        events.where((e) => e.status == EventStatus.published).length;
    final draftEvents =
        events.where((e) => e.status == EventStatus.draft).length;
    final cancelledEvents =
        events.where((e) => e.status == EventStatus.cancelled).length;
    final upcomingEvents = events
        .where(
          (e) =>
              e.status == EventStatus.published && e.endTime.toUtc().isAfter(now),
        )
        .length;

    final activeEvents =
        events.where((e) => e.status != EventStatus.cancelled).toList();
    final totalCapacity = activeEvents.fold<int>(0, (s, e) => s + e.capacity);
    final availableSeats = activeEvents.fold<int>(
      0,
      (s, e) => s + max(0, e.capacity - e.registeredCount),
    );

    if (events.isEmpty) {
      return OrganizerDashboardStats(
        totalEvents: 0,
        publishedEvents: 0,
        draftEvents: 0,
        cancelledEvents: 0,
        upcomingEvents: 0,
        totalRegistrations: 0,
        confirmedRegistrations: 0,
        cancelledRegistrations: 0,
        totalCapacity: 0,
        availableSeats: 0,
        checkedInCount: 0,
        events: [],
        recentRegistrations: [],
      );
    }

    final eventIds = events.map((e) => e.id!).toSet();
    final allRegs = await EventRegistration.db.find(
      session,
      where: (t) => t.eventId.inSet(eventIds),
      orderByList: (t) => [t.registeredAt.desc()],
    );

    final confirmedCount = allRegs
        .where((r) => r.status == RegistrationStatus.confirmed)
        .length;
    final cancelledCount = allRegs
        .where((r) => r.status == RegistrationStatus.cancelled)
        .length;

    final checkedInCount = await TicketCheckIn.db.count(
      session,
      where: (t) => t.eventId.inSet(eventIds),
    );

    final recentSlice = allRegs.take(15).toList();
    final recentRecords = await _buildParticipantRecords(session, recentSlice);

    return OrganizerDashboardStats(
      totalEvents: events.length,
      publishedEvents: publishedEvents,
      draftEvents: draftEvents,
      cancelledEvents: cancelledEvents,
      upcomingEvents: upcomingEvents,
      totalRegistrations: allRegs.length,
      confirmedRegistrations: confirmedCount,
      cancelledRegistrations: cancelledCount,
      totalCapacity: totalCapacity,
      availableSeats: availableSeats,
      checkedInCount: checkedInCount,
      events: events,
      recentRegistrations: recentRecords,
    );
  }

  /// Lists participants registered for a specific event owned by the organizer.
  Future<List<ParticipantRecord>> getEventParticipants(
    Session session, {
    required int eventId,
    RegistrationStatus? statusFilter,
    String? searchQuery,
  }) async {
    final organizer = await requireOrganizerProfile(session);
    final event = await Event.db.findById(session, eventId);
    if (event == null) {
      failWith('not_found', 'Event not found.');
    }
    if (event.organizerId != organizer.id) {
      failWith('forbidden', 'You can only view participants for your own events.');
    }

    final regs = await EventRegistration.db.find(
      session,
      where: (t) {
        var expr = t.eventId.equals(eventId);
        if (statusFilter != null) {
          expr = expr & t.status.equals(statusFilter);
        }
        return expr;
      },
      orderByList: (t) => [t.registeredAt.desc()],
    );

    final records = await _buildParticipantRecords(session, regs);
    final query = searchQuery?.trim().toLowerCase() ?? '';
    if (query.isEmpty) return records;

    return records.where((r) {
      return r.participantName.toLowerCase().contains(query) ||
          r.participantEmail.toLowerCase().contains(query) ||
          r.registration.registrationCode.toLowerCase().contains(query) ||
          (r.ticketCode?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  /// Allows an organizer to cancel a participant registration for their own event.
  Future<ParticipantRecord> cancelParticipantRegistration(
    Session session, {
    required int registrationId,
  }) async {
    final organizer = await requireOrganizerProfile(session);

    return session.db.transaction((tx) async {
      final registration = await EventRegistration.db.findById(
        session,
        registrationId,
        transaction: tx,
      );
      if (registration == null) {
        failWith('not_found', 'Registration not found.');
      }

      await session.db.unsafeQuery(
        'SELECT id FROM "event" WHERE id = @eventId FOR UPDATE',
        parameters: QueryParameters.named({'eventId': registration.eventId}),
        transaction: tx,
      );

      final event = await Event.db.findById(
        session,
        registration.eventId,
        transaction: tx,
      );
      if (event == null) {
        failWith('not_found', 'Event not found.');
      }
      if (event.organizerId != organizer.id) {
        failWith(
          'forbidden',
          'You can only manage participants for your own events.',
        );
      }
      if (registration.status == RegistrationStatus.cancelled) {
        failWith('already_cancelled', 'Registration is already cancelled.');
      }

      final now = DateTime.now().toUtc();
      await Event.db.updateRow(
        session,
        event.copyWith(
          registeredCount: max(0, event.registeredCount - 1),
          updatedAt: now,
        ),
        transaction: tx,
      );

      final updatedReg = await EventRegistration.db.updateRow(
        session,
        registration.copyWith(
          status: RegistrationStatus.cancelled,
          cancelledAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await EventTicket.db.updateWhere(
        session,
        where: (t) =>
            t.registrationId.equals(registrationId) &
            t.status.equals(TicketStatus.valid),
        columnValues: (t) => [t.status(TicketStatus.cancelled)],
        transaction: tx,
      );

      final records = await _buildParticipantRecords(
        session,
        [updatedReg],
        transaction: tx,
      );
      return records.first;
    });
  }

  /// Looks up a ticket by QR payload or ticket ID without mutating check-in state.
  Future<TicketVerificationResult> lookupTicket(
    Session session, {
    required String codeOrQrPayload,
    int? eventId,
  }) async {
    final organizer = await requireOrganizerProfile(session);
    final parsed = parseTicketInput(session, codeOrQrPayload);
    if (!parsed.signatureValid) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: false,
        message: 'Invalid or tampered ticket QR signature.',
      );
    }

    final ticket = await EventTicket.db.findFirstRow(
      session,
      where: (t) => t.ticketCode.equals(parsed.ticketCode),
    );
    if (ticket == null) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: false,
        message: 'No ticket found for code "${parsed.ticketCode}".',
      );
    }

    if (parsed.eventId != null && parsed.eventId != ticket.eventId) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: false,
        message: 'Ticket QR payload does not match the ticket event.',
      );
    }

    if (eventId != null && ticket.eventId != eventId) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: false,
        message: 'This ticket belongs to a different event.',
      );
    }

    final event = await Event.db.findById(session, ticket.eventId);
    if (event == null || event.organizerId != organizer.id) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: false,
        message: 'You are not authorized to verify tickets for this event.',
      );
    }

    final participant = await UserProfile.db.findById(
      session,
      ticket.participantId,
    );
    final registration = await EventRegistration.db.findById(
      session,
      ticket.registrationId,
    );
    final existingCheckIn = await TicketCheckIn.db.findFirstRow(
      session,
      where: (t) => t.ticketId.equals(ticket.id!),
    );

    if (event.status == EventStatus.cancelled) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: false,
        message: 'This event has been cancelled.',
        ticket: ticket,
        event: event,
        registration: registration,
        participantName: participant?.fullName,
        participantEmail: participant?.email,
        checkIn: existingCheckIn,
      );
    }

    if (ticket.status == TicketStatus.cancelled ||
        registration?.status == RegistrationStatus.cancelled) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: false,
        message: 'This ticket has been cancelled.',
        ticket: ticket,
        event: event,
        registration: registration,
        participantName: participant?.fullName,
        participantEmail: participant?.email,
        checkIn: existingCheckIn,
      );
    }

    if (ticket.status == TicketStatus.used || existingCheckIn != null) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: true,
        message: 'Ticket has already been checked in.',
        ticket: ticket,
        event: event,
        registration: registration,
        participantName: participant?.fullName,
        participantEmail: participant?.email,
        checkIn: existingCheckIn,
      );
    }

    return TicketVerificationResult(
      valid: true,
      alreadyCheckedIn: false,
      message: 'Ticket is valid and ready for check-in.',
      ticket: ticket,
      event: event,
      registration: registration,
      participantName: participant?.fullName,
      participantEmail: participant?.email,
    );
  }

  /// Verifies a ticket and records a one-time check-in atomically, preventing
  /// duplicate check-ins even under concurrent requests.
  Future<TicketVerificationResult> checkInTicket(
    Session session, {
    required String codeOrQrPayload,
    int? eventId,
    String method = 'manual_lookup',
    String? notes,
  }) async {
    final organizer = await requireOrganizerProfile(session);
    final parsed = parseTicketInput(session, codeOrQrPayload);
    if (!parsed.signatureValid) {
      return TicketVerificationResult(
        valid: false,
        alreadyCheckedIn: false,
        message: 'Invalid or tampered ticket QR signature.',
      );
    }

    return session.db.transaction((tx) async {
      await session.db.unsafeQuery(
        'SELECT id FROM "event_ticket" WHERE "ticketCode" = @code FOR UPDATE',
        parameters: QueryParameters.named({'code': parsed.ticketCode}),
        transaction: tx,
      );

      final ticket = await EventTicket.db.findFirstRow(
        session,
        where: (t) => t.ticketCode.equals(parsed.ticketCode),
        transaction: tx,
      );
      if (ticket == null) {
        return TicketVerificationResult(
          valid: false,
          alreadyCheckedIn: false,
          message: 'No ticket found for code "${parsed.ticketCode}".',
        );
      }

      if (parsed.eventId != null && parsed.eventId != ticket.eventId) {
        return TicketVerificationResult(
          valid: false,
          alreadyCheckedIn: false,
          message: 'Ticket QR payload does not match the ticket event.',
        );
      }

      if (eventId != null && ticket.eventId != eventId) {
        return TicketVerificationResult(
          valid: false,
          alreadyCheckedIn: false,
          message: 'This ticket belongs to a different event.',
        );
      }

      final event = await Event.db.findById(
        session,
        ticket.eventId,
        transaction: tx,
      );
      if (event == null || event.organizerId != organizer.id) {
        return TicketVerificationResult(
          valid: false,
          alreadyCheckedIn: false,
          message: 'You are not authorized to check in tickets for this event.',
        );
      }

      final participant = await UserProfile.db.findById(
        session,
        ticket.participantId,
        transaction: tx,
      );
      final registration = await EventRegistration.db.findById(
        session,
        ticket.registrationId,
        transaction: tx,
      );
      final existingCheckIn = await TicketCheckIn.db.findFirstRow(
        session,
        where: (t) => t.ticketId.equals(ticket.id!),
        transaction: tx,
      );

      if (event.status == EventStatus.cancelled) {
        return TicketVerificationResult(
          valid: false,
          alreadyCheckedIn: false,
          message: 'Cannot check in: this event has been cancelled.',
          ticket: ticket,
          event: event,
          registration: registration,
          participantName: participant?.fullName,
          participantEmail: participant?.email,
          checkIn: existingCheckIn,
        );
      }

      if (ticket.status == TicketStatus.cancelled ||
          registration?.status == RegistrationStatus.cancelled) {
        return TicketVerificationResult(
          valid: false,
          alreadyCheckedIn: false,
          message: 'Cannot check in: this ticket has been cancelled.',
          ticket: ticket,
          event: event,
          registration: registration,
          participantName: participant?.fullName,
          participantEmail: participant?.email,
          checkIn: existingCheckIn,
        );
      }

      if (ticket.status == TicketStatus.used || existingCheckIn != null) {
        return TicketVerificationResult(
          valid: false,
          alreadyCheckedIn: true,
          message: 'Duplicate check-in blocked: this ticket was already used.',
          ticket: ticket,
          event: event,
          registration: registration,
          participantName: participant?.fullName,
          participantEmail: participant?.email,
          checkIn: existingCheckIn,
        );
      }

      final now = DateTime.now().toUtc();
      final updatedTicket = await EventTicket.db.updateRow(
        session,
        ticket.copyWith(
          status: TicketStatus.used,
          usedAt: now,
        ),
        transaction: tx,
      );

      final checkIn = await TicketCheckIn.db.insertRow(
        session,
        TicketCheckIn(
          ticketId: ticket.id!,
          eventId: event.id!,
          checkedInById: organizer.id!,
          checkedInAt: now,
          method: method.trim().isEmpty ? 'manual_lookup' : method.trim(),
          notes: (notes?.trim().isNotEmpty ?? false) ? notes!.trim() : null,
        ),
        transaction: tx,
      );

      return TicketVerificationResult(
        valid: true,
        alreadyCheckedIn: false,
        message: 'Check-in successful! Welcome ${participant?.fullName ?? 'guest'}.',
        ticket: updatedTicket,
        event: event,
        registration: registration,
        participantName: participant?.fullName,
        participantEmail: participant?.email,
        checkIn: checkIn,
      );
    });
  }

  Future<List<ParticipantRecord>> _buildParticipantRecords(
    Session session,
    List<EventRegistration> regs, {
    Transaction? transaction,
  }) async {
    if (regs.isEmpty) return [];

    final participantIds = regs.map((r) => r.participantId).toSet();
    final regIds = regs.map((r) => r.id!).toSet();

    final participants = await UserProfile.db.find(
      session,
      where: (t) => t.id.inSet(participantIds),
      transaction: transaction,
    );
    final participantById = {for (final p in participants) p.id!: p};

    final tickets = await EventTicket.db.find(
      session,
      where: (t) => t.registrationId.inSet(regIds),
      orderByList: (t) => [t.issuedAt.desc()],
      transaction: transaction,
    );
    final ticketByRegId = <int, EventTicket>{};
    for (final t in tickets) {
      ticketByRegId.putIfAbsent(t.registrationId, () => t);
    }

    final ticketIds = ticketByRegId.values.map((t) => t.id!).toSet();
    final checkIns = ticketIds.isEmpty
        ? <TicketCheckIn>[]
        : await TicketCheckIn.db.find(
            session,
            where: (t) => t.ticketId.inSet(ticketIds),
            transaction: transaction,
          );
    final checkInByTicketId = {
      for (final c in checkIns) c.ticketId: c,
    };

    return regs.map((reg) {
      final participant = participantById[reg.participantId];
      final ticket = ticketByRegId[reg.id!];
      final checkIn = ticket != null ? checkInByTicketId[ticket.id!] : null;

      return ParticipantRecord(
        registration: reg,
        participantName: participant?.fullName ?? 'Unknown Participant',
        participantEmail: participant?.email ?? '',
        participantPhone: participant?.phone,
        ticketCode: ticket?.ticketCode,
        ticketStatus: ticket?.status,
        checkedInAt: checkIn?.checkedInAt,
      );
    }).toList();
  }
}
