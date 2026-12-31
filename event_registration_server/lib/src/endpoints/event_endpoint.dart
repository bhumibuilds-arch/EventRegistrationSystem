import 'dart:math';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../generated/protocol.dart';
import '../helpers/session_helpers.dart';

/// Endpoint for event discovery, banner uploads, and organizer event management.
class EventEndpoint extends Endpoint {
  static const int _maxBannerBytes = 5 * 1024 * 1024;
  static const Set<String> _allowedExtensions = {
    '.png',
    '.jpg',
    '.jpeg',
    '.webp',
  };

  /// Returns supported event categories.
  Future<List<String>> getCategories(Session session) async {
    return kDefaultEventCategories;
  }

  /// Browses published events with optional search, category, type, and date filters.
  Future<List<EventDetailsView>> listEvents(
    Session session, {
    String? searchQuery,
    String? category,
    EventType? eventType,
    DateTime? startAfter,
    DateTime? startBefore,
    bool upcomingOnly = true,
    bool newestFirst = false,
  }) async {
    final now = DateTime.now().toUtc();
    final events = await Event.db.find(
      session,
      where: (t) {
        var expr = t.status.equals(EventStatus.published);
        if (upcomingOnly) {
          expr = expr & (t.endTime >= now);
        }
        if (category != null &&
            category.trim().isNotEmpty &&
            category.trim().toLowerCase() != 'all') {
          expr = expr & t.category.equals(category.trim());
        }
        if (eventType != null) {
          expr = expr & t.eventType.equals(eventType);
        }
        if (startAfter != null) {
          expr = expr & (t.startTime >= startAfter.toUtc());
        }
        if (startBefore != null) {
          expr = expr & (t.startTime <= startBefore.toUtc());
        }
        return expr;
      },
      orderByList: (t) => [
        newestFirst ? t.createdAt.desc() : t.startTime.asc(),
      ],
    );

    final query = searchQuery?.trim().toLowerCase() ?? '';
    final filteredEvents = query.isEmpty
        ? events
        : events.where((e) {
            return e.title.toLowerCase().contains(query) ||
                e.description.toLowerCase().contains(query) ||
                e.venue.toLowerCase().contains(query) ||
                e.location.toLowerCase().contains(query) ||
                e.category.toLowerCase().contains(query);
          }).toList();

    return _enrichEvents(session, filteredEvents);
  }

  /// Returns details for a single event, including organizer info and caller's
  /// registration/ticket if signed in.
  Future<EventDetailsView> getEventDetails(
    Session session, {
    required int eventId,
  }) async {
    final event = await Event.db.findById(session, eventId);
    if (event == null) {
      failWith('not_found', 'Event not found.');
    }

    if (event.status == EventStatus.draft) {
      final authInfo = session.authenticated;
      if (authInfo == null) {
        failWith('not_found', 'Event not found.');
      }
      final callerProfile = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authInfo.authUserId),
      );
      if (callerProfile == null || callerProfile.id != event.organizerId) {
        failWith('not_found', 'Event not found.');
      }
    }

    final enriched = await _enrichEvents(session, [event]);
    return enriched.first;
  }

  /// Uploads an event banner image to Serverpod public storage.
  Future<BannerUploadResult> uploadBanner(
    Session session, {
    required String fileName,
    required ByteData data,
  }) async {
    final organizer = await requireOrganizerProfile(session);
    if (data.lengthInBytes <= 0 || data.lengthInBytes > _maxBannerBytes) {
      failWith(
        'validation_error',
        'Banner image must be between 1 byte and 5 MB.',
      );
    }

    final lower = fileName.trim().toLowerCase();
    final dotIndex = lower.lastIndexOf('.');
    final ext = dotIndex >= 0 ? lower.substring(dotIndex) : '';
    if (!_allowedExtensions.contains(ext)) {
      failWith(
        'validation_error',
        'Unsupported banner image format. Use PNG, JPG, or WebP.',
      );
    }

    final storagePath =
        'banners/org_${organizer.id}_${DateTime.now().millisecondsSinceEpoch}_${generateUniqueCode('IMG', groups: 1, groupLen: 6)}$ext';

    await session.storage.storeFile(
      storageId: 'public',
      path: storagePath,
      byteData: data,
    );

    final publicUrl = await session.storage.publicDownloadUrl(
      storageId: 'public',
      path: storagePath,
    );

    return BannerUploadResult(
      url: publicUrl.toString(),
      storagePath: storagePath,
    );
  }

  /// Creates a new event owned by the authenticated organizer.
  Future<Event> createEvent(
    Session session, {
    required String title,
    required String description,
    required String category,
    String? bannerUrl,
    String? bannerStoragePath,
    required String venue,
    required String location,
    String? meetingUrl,
    required EventType eventType,
    required DateTime startTime,
    required DateTime endTime,
    required DateTime registrationDeadline,
    required int capacity,
    bool publishImmediately = false,
  }) async {
    final organizer = await requireOrganizerProfile(session);
    _validateEventFields(
      title: title,
      description: description,
      category: category,
      venue: venue,
      location: location,
      eventType: eventType,
      meetingUrl: meetingUrl,
      startTime: startTime,
      endTime: endTime,
      registrationDeadline: registrationDeadline,
      capacity: capacity,
    );

    final now = DateTime.now().toUtc();
    return Event.db.insertRow(
      session,
      Event(
        organizerId: organizer.id!,
        title: title.trim(),
        description: description.trim(),
        category: category.trim(),
        bannerUrl: _nullIfEmpty(bannerUrl),
        bannerStoragePath: _nullIfEmpty(bannerStoragePath),
        venue: venue.trim(),
        location: location.trim(),
        meetingUrl: _nullIfEmpty(meetingUrl),
        eventType: eventType,
        startTime: startTime.toUtc(),
        endTime: endTime.toUtc(),
        registrationDeadline: registrationDeadline.toUtc(),
        capacity: capacity,
        registeredCount: 0,
        status: publishImmediately ? EventStatus.published : EventStatus.draft,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Updates an existing event owned by the authenticated organizer.
  Future<Event> updateEvent(
    Session session, {
    required int eventId,
    required String title,
    required String description,
    required String category,
    String? bannerUrl,
    String? bannerStoragePath,
    required String venue,
    required String location,
    String? meetingUrl,
    required EventType eventType,
    required DateTime startTime,
    required DateTime endTime,
    required DateTime registrationDeadline,
    required int capacity,
  }) async {
    final organizer = await requireOrganizerProfile(session);
    final existing = await Event.db.findById(session, eventId);
    if (existing == null) {
      failWith('not_found', 'Event not found.');
    }
    if (existing.organizerId != organizer.id) {
      failWith('forbidden', 'You can only edit your own events.');
    }

    _validateEventFields(
      title: title,
      description: description,
      category: category,
      venue: venue,
      location: location,
      eventType: eventType,
      meetingUrl: meetingUrl,
      startTime: startTime,
      endTime: endTime,
      registrationDeadline: registrationDeadline,
      capacity: capacity,
    );

    if (capacity < existing.registeredCount) {
      failWith(
        'validation_error',
        'Capacity ($capacity) cannot be less than current confirmed registrations (${existing.registeredCount}).',
      );
    }

    final updated = existing.copyWith(
      title: title.trim(),
      description: description.trim(),
      category: category.trim(),
      bannerUrl: _nullIfEmpty(bannerUrl),
      bannerStoragePath: _nullIfEmpty(bannerStoragePath),
      venue: venue.trim(),
      location: location.trim(),
      meetingUrl: _nullIfEmpty(meetingUrl),
      eventType: eventType,
      startTime: startTime.toUtc(),
      endTime: endTime.toUtc(),
      registrationDeadline: registrationDeadline.toUtc(),
      capacity: capacity,
      updatedAt: DateTime.now().toUtc(),
    );

    return Event.db.updateRow(session, updated);
  }

  /// Publishes, unpublishes (draft), or cancels an organizer's own event.
  Future<Event> updateEventStatus(
    Session session, {
    required int eventId,
    required EventStatus status,
  }) async {
    final organizer = await requireOrganizerProfile(session);

    return session.db.transaction((tx) async {
      final existing = await Event.db.findById(
        session,
        eventId,
        transaction: tx,
      );
      if (existing == null) {
        failWith('not_found', 'Event not found.');
      }
      if (existing.organizerId != organizer.id) {
        failWith('forbidden', 'You can only manage your own events.');
      }

      final updated = await Event.db.updateRow(
        session,
        existing.copyWith(
          status: status,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      if (status == EventStatus.cancelled) {
        await EventTicket.db.updateWhere(
          session,
          where: (t) =>
              t.eventId.equals(eventId) & t.status.equals(TicketStatus.valid),
          columnValues: (t) => [t.status(TicketStatus.cancelled)],
          transaction: tx,
        );
      }

      return updated;
    });
  }

  /// Permanently deletes an organizer's own event.
  Future<void> deleteEvent(
    Session session, {
    required int eventId,
  }) async {
    final organizer = await requireOrganizerProfile(session);
    final existing = await Event.db.findById(session, eventId);
    if (existing == null) {
      failWith('not_found', 'Event not found.');
    }
    if (existing.organizerId != organizer.id) {
      failWith('forbidden', 'You can only delete your own events.');
    }

    await Event.db.deleteRow(session, existing);
  }

  /// Lists all events created by the authenticated organizer.
  Future<List<Event>> getMyOrganizedEvents(Session session) async {
    final organizer = await requireOrganizerProfile(session);
    return Event.db.find(
      session,
      where: (t) => t.organizerId.equals(organizer.id!),
      orderBy: (t) => t.startTime,
    );
  }

  Future<List<EventDetailsView>> _enrichEvents(
    Session session,
    List<Event> events,
  ) async {
    if (events.isEmpty) return [];

    final organizerIds = events.map((e) => e.organizerId).toSet();
    final organizers = await UserProfile.db.find(
      session,
      where: (t) => t.id.inSet(organizerIds),
    );
    final organizerById = {
      for (final org in organizers) org.id!: org,
    };

    UserProfile? currentUser;
    final authInfo = session.authenticated;
    if (authInfo != null) {
      currentUser = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authInfo.authUserId),
      );
    }

    final eventIds = events.map((e) => e.id!).toSet();
    final Map<int, EventRegistration> myRegsByEvent = {};
    final Map<int, EventTicket> myTicketsByReg = {};

    if (currentUser != null) {
      final regs = await EventRegistration.db.find(
        session,
        where: (t) =>
            t.participantId.equals(currentUser!.id!) &
            t.eventId.inSet(eventIds),
      );
      for (final reg in regs) {
        myRegsByEvent[reg.eventId] = reg;
      }

      if (regs.isNotEmpty) {
        final regIds = regs.map((r) => r.id!).toSet();
        final tickets = await EventTicket.db.find(
          session,
          where: (t) => t.registrationId.inSet(regIds),
          orderByList: (t) => [t.issuedAt.desc()],
        );
        for (final ticket in tickets) {
          myTicketsByReg.putIfAbsent(ticket.registrationId, () => ticket);
        }
      }
    }

    return events.map((event) {
      final org = organizerById[event.organizerId];
      final myReg = myRegsByEvent[event.id!];
      final isRegistered =
          myReg != null && myReg.status == RegistrationStatus.confirmed;
      final myTicket = isRegistered ? myTicketsByReg[myReg.id!] : null;

      return EventDetailsView(
        event: event,
        organizerName: org?.fullName ?? 'Event Organizer',
        organizerOrganization: org?.organization,
        organizerBio: org?.bio,
        availableSeats: max(0, event.capacity - event.registeredCount),
        isRegistered: isRegistered,
        myRegistration: myReg,
        myTicket: myTicket,
      );
    }).toList();
  }

  void _validateEventFields({
    required String title,
    required String description,
    required String category,
    required String venue,
    required String location,
    required EventType eventType,
    String? meetingUrl,
    required DateTime startTime,
    required DateTime endTime,
    required DateTime registrationDeadline,
    required int capacity,
  }) {
    if (title.trim().length < 3) {
      failWith('validation_error', 'Event title must be at least 3 characters.');
    }
    if (description.trim().length < 10) {
      failWith(
        'validation_error',
        'Description must be at least 10 characters.',
      );
    }
    if (category.trim().isEmpty) {
      failWith('validation_error', 'Please select an event category.');
    }
    if (venue.trim().isEmpty) {
      failWith('validation_error', 'Venue or platform name is required.');
    }
    if (location.trim().isEmpty) {
      failWith('validation_error', 'Location is required.');
    }
    if (eventType == EventType.online &&
        (meetingUrl != null && meetingUrl.trim().isNotEmpty)) {
      final uri = Uri.tryParse(meetingUrl.trim());
      if (uri == null || !uri.hasScheme) {
        failWith(
          'validation_error',
          'Please enter a valid meeting URL starting with http:// or https://.',
        );
      }
    }
    if (!endTime.toUtc().isAfter(startTime.toUtc())) {
      failWith('validation_error', 'End time must be after the start time.');
    }
    if (registrationDeadline.toUtc().isAfter(endTime.toUtc())) {
      failWith(
        'validation_error',
        'Registration deadline cannot be after the event end time.',
      );
    }
    if (capacity < 1 || capacity > 100000) {
      failWith(
        'validation_error',
        'Participant limit must be between 1 and 100,000.',
      );
    }
  }

  String? _nullIfEmpty(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
