import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'my_tickets_screen.dart';

class EventRegistrationScreen extends StatefulWidget {
  final EventDetailsView details;
  final AppSessionController controller;

  const EventRegistrationScreen({
    super.key,
    required this.details,
    required this.controller,
  });

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  final _notesController = TextEditingController();
  bool _acceptedTerms = true;
  bool _submitting = false;
  String? _error;
  RegistrationWithTicket? _completed;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_acceptedTerms) {
      setState(() => _error = 'Please confirm your registration details.');
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      final res = await client.registration.registerForEvent(
        eventId: widget.details.event.id!,
        notes: _notesController.text,
      );
      if (!mounted) return;
      setState(() {
        _completed = res;
        _submitting = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatErrorMessage(e);
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final completed = _completed;
    final event = widget.details.event;
    final user = widget.controller.currentUser;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.of(context).pop(completed != null);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            completed == null ? 'Confirm Registration' : 'Registration Confirmed',
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(completed != null),
          ),
        ),
        body: SingleChildScrollView(
          child: ResponsiveContainer(
            maxWidth: 680,
            child: completed != null
                ? _buildSuccessState(completed)
                : _buildForm(event, user),
          ),
        ),
      ),
    );
  }

  Widget _buildForm(Event event, UserProfile? user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                SizedBox(
                  width: 96,
                  child: EventBannerImage(
                    bannerUrl: event.bannerUrl,
                    category: event.category,
                    height: 76,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        kDateTimeFormatter.format(event.startTime.toLocal()),
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${event.venue} • ${widget.details.availableSeats} slots left',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.navy,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Participant Information',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 12),
                Text('Name: ${user?.fullName ?? '-'}'),
                const SizedBox(height: 4),
                Text('Email: ${user?.email ?? '-'}'),
                if (user?.phone != null) ...[
                  const SizedBox(height: 4),
                  Text('Phone: ${user!.phone}'),
                ],
                const SizedBox(height: 16),
                TextField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Notes for Organizer (Optional)',
                    hintText:
                        'Dietary preferences, accessibility needs, or questions...',
                  ),
                ),
                const SizedBox(height: 12),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _acceptedTerms,
                  onChanged: (v) => setState(() => _acceptedTerms = v ?? false),
                  title: const Text(
                    'I confirm my registration details and understand seats are limited.',
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.errorBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _error!,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
        const SizedBox(height: 20),
        FilledButton(
          onPressed: _submitting ? null : _submit,
          child: _submitting
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Complete Registration & Generate Ticket'),
        ),
      ],
    );
  }

  Widget _buildSuccessState(RegistrationWithTicket completed) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.successBg,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 44,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'You are registered!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              completed.event.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.indigoSoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    'Registration ID: ${completed.registration.registrationCode}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                  if (completed.ticket != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Ticket ID: ${completed.ticket!.ticketCode}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.indigo,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text('Back to Event'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: completed.ticket == null
                        ? null
                        : () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) =>
                                    TicketDetailScreen(item: completed),
                              ),
                            );
                          },
                    icon: const Icon(Icons.qr_code_2),
                    label: const Text('Open Ticket'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
