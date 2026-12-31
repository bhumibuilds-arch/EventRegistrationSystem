import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/session_helpers.dart';

/// Endpoint for participant event registrations and personal tickets.
class RegistrationEndpoint extends Endpoint {
  /// Registers the authenticated participant for an event atomically,
  /// enforcing capacity, deadline, event status, and duplicate prevention.
  Future<RegistrationWithTicket> registerForEvent(
    Session session, {
    required int eventId,
    String? notes,
  }) async {
    final participant = await requireAuthenticatedUserProfile(session);
    if (participant.role != UserRole.participant) {
      failWith(
        'forbidden',
        'Only participant accounts can register for events.',
      );
    }

    final cleanNotes =
        (notes?.trim().isNotEmpty ?? false) ? notes!.trim() : null;

    return session.db.transaction((tx) async {
      // Lock the event row to serialize concurrent capacity checks safely.
      await session.db.unsafeQuery(
        'SELECT id FROM "event" WHERE id = @eventId FOR UPDATE',
        parameters: QueryParameters.named({'eventId': eventId}),
        transaction: tx,
      );

      final event = await Event.db.findById(
        session,
        eventId,
        transaction: tx,
      );
      if (event == null) {
        failWith('not_found', 'Event not found.');
      }
      if (event.status == EventStatus.cancelled) {
        failWith(
          'event_cancelled',
          'Registration is unavailable because this event has been cancelled.',
        );
      }
      if (event.status != EventStatus.published) {
        failWith(
          'event_not_published',
          'Registration is not open for unpublished events.',
        );
      }

      final now = DateTime.now().toUtc();
      if (now.isAfter(event.registrationDeadline.toUtc())) {
        failWith(
          'deadline_passed',
          'The registration deadline for this event has passed.',
        );
      }

      final existingReg = await EventRegistration.db.findFirstRow(
        session,
        where: (t) =>
            t.eventId.equals(eventId) & t.participantId.equals(participant.id!),
        transaction: tx,
      );

      if (existingReg != null &&
          existingReg.status == RegistrationStatus.confirmed) {
        failWith(
          'duplicate_registration',
          'You are already registered for this event.',
        );
      }

      if (event.registeredCount >= event.capacity) {
        failWith(
          'capacity_reached',
          'This event has reached full capacity.',
        );
      }

      final registrationCode = generateUniqueCode('REG');
      final EventRegistration savedRegistration;

      if (existingReg != null) {
        savedRegistration = await EventRegistration.db.updateRow(
          session,
          existingReg.copyWith(
            registrationCode: registrationCode,
            status: RegistrationStatus.confirmed,
            notes: cleanNotes,
            registeredAt: now,
            cancelledAt: null,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } else {
        savedRegistration = await EventRegistration.db.insertRow(
          session,
          EventRegistration(
            eventId: eventId,
            participantId: participant.id!,
            registrationCode: registrationCode,
            status: RegistrationStatus.confirmed,
            notes: cleanNotes,
            registeredAt: now,
            updatedAt: now,
          ),
          transaction: tx,
        );
      }

      final updatedEvent = await Event.db.updateRow(
        session,
        event.copyWith(
          registeredCount: event.registeredCount + 1,
          updatedAt: now,
        ),
        transaction: tx,
      );

      final ticketCode = generateUniqueCode('TKT');
      final qrPayload = buildSignedQrPayload(
        session,
        ticketCode: ticketCode,
        eventId: eventId,
      );

      final savedTicket = await EventTicket.db.insertRow(
        session,
        EventTicket(
          registrationId: savedRegistration.id!,
          eventId: eventId,
          participantId: participant.id!,
          ticketCode: ticketCode,
          qrPayload: qrPayload,
          status: TicketStatus.valid,
          issuedAt: now,
        ),
        transaction: tx,
      );

      final organizer = await UserProfile.db.findById(
        session,
        updatedEvent.organizerId,
        transaction: tx,
      );

      return RegistrationWithTicket(
        registration: savedRegistration,
        event: updatedEvent,
        ticket: savedTicket,
        organizerName: organizer?.fullName ?? 'Event Organizer',
        participantName: participant.fullName,
        checkIn: null,
      );
    });
  }

  /// Cancels the authenticated participant's own registration and invalidates
  /// its active ticket while freeing up the event slot.
  Future<RegistrationWithTicket> cancelRegistration(
    Session session, {
    required int registrationId,
  }) async {
    final participant = await requireAuthenticatedUserProfile(session);

    return session.db.transaction((tx) async {
      final registration = await EventRegistration.db.findById(
        session,
        registrationId,
        transaction: tx,
      );
      if (registration == null) {
        failWith('not_found', 'Registration not found.');
      }
      if (registration.participantId != participant.id) {
        failWith('forbidden', 'You can only cancel your own registrations.');
      }
      if (registration.status == RegistrationStatus.cancelled) {
        failWith('already_cancelled', 'This registration is already cancelled.');
      }

      final usedTickets = await EventTicket.db.find(
        session,
        where: (t) =>
            t.registrationId.equals(registrationId) &
            t.status.equals(TicketStatus.used),
        transaction: tx,
      );
      if (usedTickets.isNotEmpty) {
        failWith(
          'already_checked_in',
          'Cannot cancel a registration after the ticket has been checked in.',
        );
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
        failWith('not_found', 'Associated event not found.');
      }

      final now = DateTime.now().toUtc();
      final updatedEvent = await Event.db.updateRow(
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

      final latestTicket = await EventTicket.db.findFirstRow(
        session,
        where: (t) => t.registrationId.equals(registrationId),
        orderByList: (t) => [t.issuedAt.desc()],
        transaction: tx,
      );

      final organizer = await UserProfile.db.findById(
        session,
        updatedEvent.organizerId,
        transaction: tx,
      );

      return RegistrationWithTicket(
        registration: updatedReg,
        event: updatedEvent,
        ticket: latestTicket,
        organizerName: organizer?.fullName ?? 'Event Organizer',
        participantName: participant.fullName,
        checkIn: null,
      );
    });
  }

  /// Lists all registrations belonging to the authenticated participant.
  Future<List<RegistrationWithTicket>> getMyRegistrations(
    Session session,
  ) async {
    final participant = await requireAuthenticatedUserProfile(session);
    final registrations = await EventRegistration.db.find(
      session,
      where: (t) => t.participantId.equals(participant.id!),
      orderByList: (t) => [t.registeredAt.desc()],
    );

    return _buildRegistrationViews(session, registrations, participant);
  }

  /// Lists all tickets issued to the authenticated participant.
  Future<List<RegistrationWithTicket>> getMyTickets(Session session) async {
    final views = await getMyRegistrations(session);
    return views.where((v) => v.ticket != null).toList();
  }

  Future<List<RegistrationWithTicket>> _buildRegistrationViews(
    Session session,
    List<EventRegistration> registrations,
    UserProfile participant,
  ) async {
    if (registrations.isEmpty) return [];

    final eventIds = registrations.map((r) => r.eventId).toSet();
    final regIds = registrations.map((r) => r.id!).toSet();

    final events = await Event.db.find(
      session,
      where: (t) => t.id.inSet(eventIds),
    );
    final eventById = {for (final e in events) e.id!: e};

    final organizerIds = events.map((e) => e.organizerId).toSet();
    final organizers = organizerIds.isEmpty
        ? <UserProfile>[]
        : await UserProfile.db.find(
            session,
            where: (t) => t.id.inSet(organizerIds),
          );
    final organizerById = {for (final o in organizers) o.id!: o};

    final tickets = await EventTicket.db.find(
      session,
      where: (t) => t.registrationId.inSet(regIds),
      orderByList: (t) => [t.issuedAt.desc()],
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
          );
    final checkInByTicketId = {
      for (final c in checkIns) c.ticketId: c,
    };

    final results = <RegistrationWithTicket>[];
    for (final reg in registrations) {
      final event = eventById[reg.eventId];
      if (event == null) continue;
      final ticket = ticketByRegId[reg.id!];
      final checkIn = ticket != null ? checkInByTicketId[ticket.id!] : null;
      final organizer = organizerById[event.organizerId];

      results.add(
        RegistrationWithTicket(
          registration: reg,
          event: event,
          ticket: ticket,
          organizerName: organizer?.fullName ?? 'Event Organizer',
          participantName: participant.fullName,
          checkIn: checkIn,
        ),
      );
    }
    return results;
  }
}
