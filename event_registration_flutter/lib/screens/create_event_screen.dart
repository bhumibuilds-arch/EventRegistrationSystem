// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../widgets/common_widgets.dart';
import '../widgets/event_form.dart';

class CreateEventScreen extends StatelessWidget {
  const CreateEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Event')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 760,
          child: EventFormWidget(
            submitLabel: 'Create Event',
            onSubmit: (values) async {
              await client.event.createEvent(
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
                publishImmediately: values.publishImmediately,
              );
              if (context.mounted) {
                showAppSnackBar(context, 'Event created successfully.');
                Navigator.of(context).pop(true);
              }
            },
          ),
        ),
      ),
    );
  }
}
