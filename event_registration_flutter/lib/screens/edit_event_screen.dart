import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../widgets/common_widgets.dart';
import '../widgets/event_form.dart';

class EditEventScreen extends StatelessWidget {
  final Event event;

  const EditEventScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Event')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 760,
          child: EventFormWidget(
            existingEvent: event,
            submitLabel: 'Save Changes',
            onSubmit: (values) async {
              await client.event.updateEvent(
                eventId: event.id!,
                title: values.title,
                description: values.description,
                category: values.category,
                bannerUrl: values.bannerUrl,
                bannerStoragePath: values.bannerStoragePath,
                venue: values.venue,
                location: values.location,
                meetingUrl: values.meetingUrl,
                eventType: values.eventType,
                startTime: values.startTime,
                endTime: values.endTime,
                registrationDeadline: values.registrationDeadline,
                capacity: values.capacity,
              );
              if (context.mounted) {
                showAppSnackBar(context, 'Event updated successfully.');
                Navigator.of(context).pop(true);
              }
            },
          ),
        ),
      ),
    );
  }
}
