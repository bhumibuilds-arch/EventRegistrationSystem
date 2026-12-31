import 'package:event_registration_client/event_registration_client.dart';
import 'package:event_registration/screens/login_screen.dart';
import 'package:event_registration/screens/my_tickets_screen.dart';
import 'package:event_registration/screens/registration_screen.dart';
import 'package:event_registration/state/app_state.dart';
import 'package:event_registration/theme/app_theme.dart';
import 'package:event_registration/widgets/common_widgets.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('LoginScreen validates empty credentials', (tester) async {
    final controller = AppSessionController();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: LoginScreen(controller: controller),
      ),
    );

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);
  });

  testWidgets('RegistrationScreen allows switching Participant and Organizer roles', (
    tester,
  ) async {
    final controller = AppSessionController();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: RegistrationScreen(controller: controller),
      ),
    );

    expect(find.text('Register as Participant'), findsOneWidget);

    await tester.tap(find.text('Event Organizer'));
    await tester.pumpAndSettle();

    expect(find.text('Register as Organizer'), findsOneWidget);
  });

  testWidgets('EventCard renders title, location, and remaining slots', (
    tester,
  ) async {
    final now = DateTime.utc(2027, 2, 10, 10, 0);
    final event = Event(
      id: 1,
      organizerId: 1,
      title: 'Serverpod Production Workshop',
      description: 'Learn migrations, endpoints, and Flutter integration.',
      category: 'Technology',
      venue: 'Auditorium B',
      location: 'Bengaluru',
      eventType: EventType.offline,
      startTime: now,
      endTime: now.add(const Duration(hours: 3)),
      registrationDeadline: now.subtract(const Duration(days: 1)),
      capacity: 100,
      registeredCount: 35,
      status: EventStatus.published,
    );
    final view = EventDetailsView(
      event: event,
      organizerName: 'Alice Organizer',
      availableSeats: 65,
      isRegistered: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: EventCard(item: view, onTap: () {}),
        ),
      ),
    );

    expect(find.text('Serverpod Production Workshop'), findsOneWidget);
    expect(find.text('65 slots left'), findsOneWidget);
    expect(find.text('By Alice Organizer'), findsOneWidget);
  });

  testWidgets('TicketDetailScreen renders QR pass and ticket metadata', (
    tester,
  ) async {
    final now = DateTime.utc(2027, 3, 1, 14, 0);
    final event = Event(
      id: 5,
      organizerId: 2,
      title: 'Design Systems Conf',
      description: 'Practical UI engineering.',
      category: 'Design',
      venue: 'Hall 1',
      location: 'Mumbai',
      eventType: EventType.offline,
      startTime: now,
      endTime: now.add(const Duration(hours: 4)),
      registrationDeadline: now.subtract(const Duration(days: 2)),
      capacity: 200,
      registeredCount: 10,
      status: EventStatus.published,
    );
    final reg = EventRegistration(
      id: 9,
      eventId: 5,
      participantId: 3,
      registrationCode: 'REG-AB12-CD34',
      status: RegistrationStatus.confirmed,
      registeredAt: now.subtract(const Duration(days: 5)),
    );
    final ticket = EventTicket(
      id: 11,
      registrationId: 9,
      eventId: 5,
      participantId: 3,
      ticketCode: 'TKT-XY89-ZW12',
      qrPayload: 'EVREG:v1:TKT-XY89-ZW12:5:abcdef1234567890',
      status: TicketStatus.valid,
      issuedAt: now.subtract(const Duration(days: 5)),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: TicketDetailScreen(
          item: RegistrationWithTicket(
            registration: reg,
            event: event,
            ticket: ticket,
            organizerName: 'Bob Host',
            participantName: 'Charlie Attendee',
          ),
        ),
      ),
    );

    expect(find.text('Design Systems Conf'), findsOneWidget);
    expect(find.text('TKT-XY89-ZW12'), findsOneWidget);
    expect(find.text('REG-AB12-CD34'), findsOneWidget);
    expect(find.text('Charlie Attendee'), findsOneWidget);
  });
}
