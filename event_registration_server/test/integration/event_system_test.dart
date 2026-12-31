import 'package:event_registration_server/src/auth/auth_setup.dart';
import 'package:event_registration_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Event Registration System Integration Tests',
    rollbackDatabase: RollbackDatabase.disabled,
    (
      sessionBuilder,
      endpoints,
    ) {
    setUp(() {
      ensureAuthServicesInitializedForTest();
    });

    Future<TestSessionBuilder> registerAndAuthUser({
      required String fullName,
      required String email,
      required String password,
      required UserRole role,
      String? organization,
    }) async {
      final authSuccess = await endpoints.authApp.register(
        sessionBuilder,
        fullName: fullName,
        email: email,
        password: password,
        role: role,
        organization: organization,
      );
      return sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authSuccess.authUserId.uuid,
          {Scope(role.name)},
        ),
      );
    }

    test('authentication, roles, and profile updates work end-to-end', () async {
      final orgSession = await registerAndAuthUser(
        fullName: 'Alice Organizer',
        email: 'alice@example.com',
        password: 'Password123!',
        role: UserRole.organizer,
        organization: 'TechConf Org',
      );

      final profile = await endpoints.authApp.getMyProfile(orgSession);
      expect(profile.fullName, 'Alice Organizer');
      expect(profile.role, UserRole.organizer);
      expect(profile.organization, 'TechConf Org');

      final updated = await endpoints.authApp.updateMyProfile(
        orgSession,
        fullName: 'Alice Lead',
        phone: '+1-555-0101',
        organization: 'TechConf Global',
        bio: 'Conference Director',
      );
      expect(updated.fullName, 'Alice Lead');
      expect(updated.phone, '+1-555-0101');
      expect(updated.bio, 'Conference Director');

      // Login with valid credentials succeeds
      final loginResult = await endpoints.authApp.login(
        sessionBuilder,
        email: 'alice@example.com',
        password: 'Password123!',
      );
      expect(loginResult.authUserId, profile.authUserId);

      // Login with wrong password throws AppException
      await expectLater(
        () => endpoints.authApp.login(
          sessionBuilder,
          email: 'alice@example.com',
          password: 'WrongPassword!',
        ),
        throwsA(isA<AppException>()),
      );

      // Duplicate email registration throws AppException
      await expectLater(
        () => endpoints.authApp.register(
          sessionBuilder,
          fullName: 'Duplicate Alice',
          email: 'ALICE@example.com',
          password: 'Password123!',
          role: UserRole.participant,
        ),
        throwsA(isA<AppException>()),
      );
    });

    test('organizer event creation, editing, publishing, and access control', () async {
      final org1 = await registerAndAuthUser(
        fullName: 'Org One',
        email: 'org1@example.com',
        password: 'Password123!',
        role: UserRole.organizer,
      );
      final org2 = await registerAndAuthUser(
        fullName: 'Org Two',
        email: 'org2@example.com',
        password: 'Password123!',
        role: UserRole.organizer,
      );
      final participant = await registerAndAuthUser(
        fullName: 'Pat Participant',
        email: 'pat@example.com',
        password: 'Password123!',
        role: UserRole.participant,
      );

      final start = DateTime.now().toUtc().add(const Duration(days: 5));
      final end = start.add(const Duration(hours: 3));
      final deadline = start.subtract(const Duration(hours: 2));

      // Participant cannot create events
      await expectLater(
        () => endpoints.event.createEvent(
          participant,
          title: 'Unauthorized Event',
          description: 'Should fail because caller is a participant.',
          category: 'Technology',
          venue: 'Main Hall',
          location: 'San Francisco, CA',
          eventType: EventType.offline,
          startTime: start,
          endTime: end,
          registrationDeadline: deadline,
          capacity: 50,
          publishImmediately: false,
        ),
        throwsA(isA<AppException>()),
      );

      final draftEvent = await endpoints.event.createEvent(
        org1,
        title: 'Flutter Summit 2027',
        description: 'Deep dive into Flutter and Serverpod architectures.',
        category: 'Technology',
        venue: 'Grand Auditorium',
        location: 'Bengaluru, India',
        eventType: EventType.offline,
        startTime: start,
        endTime: end,
        registrationDeadline: deadline,
        capacity: 2,
        publishImmediately: false,
      );
      expect(draftEvent.status, EventStatus.draft);

      // Draft event is hidden from public discovery
      final beforePublish = await endpoints.event.listEvents(
        participant,
        upcomingOnly: true,
        newestFirst: false,
      );
      expect(beforePublish, isEmpty);

      // Other organizer cannot edit or delete org1's event
      await expectLater(
        () => endpoints.event.updateEvent(
          org2,
          eventId: draftEvent.id!,
          title: 'Hijacked',
          description: 'Should not succeed for another organizer.',
          category: 'Technology',
          venue: 'Grand Auditorium',
          location: 'Bengaluru, India',
          eventType: EventType.offline,
          startTime: start,
          endTime: end,
          registrationDeadline: deadline,
          capacity: 10,
        ),
        throwsA(isA<AppException>()),
      );

      final published = await endpoints.event.updateEventStatus(
        org1,
        eventId: draftEvent.id!,
        status: EventStatus.published,
      );
      expect(published.status, EventStatus.published);

      final afterPublish = await endpoints.event.listEvents(
        participant,
        searchQuery: 'Flutter',
        category: 'Technology',
        eventType: EventType.offline,
        upcomingOnly: true,
        newestFirst: false,
      );
      expect(afterPublish.length, 1);
      expect(afterPublish.first.availableSeats, 2);
      expect(afterPublish.first.organizerName, 'Org One');
    });

    test('registration capacity, duplicate prevention, deadline, cancellation, and ticket check-in', () async {
      final orgSession = await registerAndAuthUser(
        fullName: 'Event Host',
        email: 'host@example.com',
        password: 'Password123!',
        role: UserRole.organizer,
      );
      final p1Session = await registerAndAuthUser(
        fullName: 'User One',
        email: 'u1@example.com',
        password: 'Password123!',
        role: UserRole.participant,
      );
      final p2Session = await registerAndAuthUser(
        fullName: 'User Two',
        email: 'u2@example.com',
        password: 'Password123!',
        role: UserRole.participant,
      );

      final start = DateTime.now().toUtc().add(const Duration(days: 3));
      final end = start.add(const Duration(hours: 2));
      final deadline = start.subtract(const Duration(hours: 1));

      final event = await endpoints.event.createEvent(
        orgSession,
        title: 'AI Systems Workshop',
        description: 'Hands-on workshop with live Q&A and labs.',
        category: 'Workshop',
        venue: 'Zoom Webinar Room A',
        location: 'Online',
        meetingUrl: 'https://example.com/meet',
        eventType: EventType.online,
        startTime: start,
        endTime: end,
        registrationDeadline: deadline,
        capacity: 1,
        publishImmediately: true,
      );

      // P1 registers successfully
      final reg1 = await endpoints.registration.registerForEvent(
        p1Session,
        eventId: event.id!,
      );
      expect(reg1.registration.status, RegistrationStatus.confirmed);
      expect(reg1.ticket, isNotNull);
      expect(reg1.ticket!.status, TicketStatus.valid);
      expect(reg1.ticket!.qrPayload, startsWith('EVREG:v1:'));

      // Duplicate registration by P1 is blocked
      await expectLater(
        () => endpoints.registration.registerForEvent(
          p1Session,
          eventId: event.id!,
        ),
        throwsA(isA<AppException>()),
      );

      // P2 is blocked because capacity == 1 is reached
      await expectLater(
        () => endpoints.registration.registerForEvent(
          p2Session,
          eventId: event.id!,
        ),
        throwsA(isA<AppException>()),
      );

      // P2 cannot cancel P1's registration
      await expectLater(
        () => endpoints.registration.cancelRegistration(
          p2Session,
          registrationId: reg1.registration.id!,
        ),
        throwsA(isA<AppException>()),
      );

      // P1 cancels, freeing the slot for P2
      final cancelledReg1 = await endpoints.registration.cancelRegistration(
        p1Session,
        registrationId: reg1.registration.id!,
      );
      expect(cancelledReg1.registration.status, RegistrationStatus.cancelled);
      expect(cancelledReg1.ticket!.status, TicketStatus.cancelled);

      // P2 now registers successfully
      final reg2 = await endpoints.registration.registerForEvent(
        p2Session,
        eventId: event.id!,
      );
      expect(reg2.registration.status, RegistrationStatus.confirmed);
      expect(reg2.ticket!.status, TicketStatus.valid);

      // Participant cannot verify/check-in tickets
      await expectLater(
        () => endpoints.organizer.checkInTicket(
          p2Session,
          codeOrQrPayload: reg2.ticket!.qrPayload,
          method: 'qr_scan',
        ),
        throwsA(isA<AppException>()),
      );

      // Organizer verifies cancelled ticket fails
      final cancelledLookup = await endpoints.organizer.lookupTicket(
        orgSession,
        codeOrQrPayload: reg1.ticket!.ticketCode,
      );
      expect(cancelledLookup.valid, isFalse);

      // Organizer checks in P2's ticket via QR payload
      final checkIn1 = await endpoints.organizer.checkInTicket(
        orgSession,
        codeOrQrPayload: reg2.ticket!.qrPayload,
        method: 'qr_scan',
      );
      expect(checkIn1.valid, isTrue);
      expect(checkIn1.alreadyCheckedIn, isFalse);
      expect(checkIn1.ticket!.status, TicketStatus.used);

      // Duplicate check-in is blocked!
      final checkIn2 = await endpoints.organizer.checkInTicket(
        orgSession,
        codeOrQrPayload: reg2.ticket!.ticketCode,
        method: 'manual_lookup',
      );
      expect(checkIn2.valid, isFalse);
      expect(checkIn2.alreadyCheckedIn, isTrue);

      // Organizer dashboard stats reflect everything accurately
      final stats = await endpoints.organizer.getDashboardStats(orgSession);
      expect(stats.totalEvents, 1);
      expect(stats.publishedEvents, 1);
      expect(stats.confirmedRegistrations, 1);
      expect(stats.cancelledRegistrations, 1);
      expect(stats.checkedInCount, 1);
      expect(stats.availableSeats, 0);

      // Expired deadline event blocks registration
      final expiredEvent = await endpoints.event.createEvent(
        orgSession,
        title: 'Closed Registration Event',
        description: 'Registration deadline is already in the past.',
        category: 'Business',
        venue: 'Room 101',
        location: 'Mumbai, India',
        eventType: EventType.offline,
        startTime: start,
        endTime: end,
        registrationDeadline: DateTime.now().toUtc().subtract(
          const Duration(minutes: 5),
        ),
        capacity: 10,
        publishImmediately: true,
      );
      await expectLater(
        () => endpoints.registration.registerForEvent(
          p1Session,
          eventId: expiredEvent.id!,
        ),
        throwsA(isA<AppException>()),
      );

      // Cancelled event blocks registration
      final cancelledEvent = await endpoints.event.createEvent(
        orgSession,
        title: 'Cancelled Meetup',
        description: 'This event will be cancelled before registration.',
        category: 'Community',
        venue: 'Hall B',
        location: 'Delhi, India',
        eventType: EventType.offline,
        startTime: start,
        endTime: end,
        registrationDeadline: deadline,
        capacity: 10,
        publishImmediately: true,
      );
      await endpoints.event.updateEventStatus(
        orgSession,
        eventId: cancelledEvent.id!,
        status: EventStatus.cancelled,
      );
      await expectLater(
        () => endpoints.registration.registerForEvent(
          p1Session,
          eventId: cancelledEvent.id!,
        ),
        throwsA(isA<AppException>()),
      );
    });
  });
}
