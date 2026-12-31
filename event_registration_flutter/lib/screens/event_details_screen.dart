import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'edit_event_screen.dart';
import 'event_registration_screen.dart';
import 'manage_participants_screen.dart';
import 'my_tickets_screen.dart';

class EventDetailsScreen extends StatefulWidget {
  final int eventId;
  final AppSessionController controller;

  const EventDetailsScreen({
    super.key,
    required this.eventId,
    required this.controller,
  });

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  bool _loading = true;
  bool _busy = false;
  bool _mutated = false;
  String? _error;
  EventDetailsView? _details;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await client.event.getEventDetails(
        eventId: widget.eventId,
      );
      if (!mounted) return;
      setState(() {
        _details = result;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatErrorMessage(e);
        _loading = false;
      });
    }
  }

  Future<void> _cancelRegistration() async {
    final reg = _details?.myRegistration;
    if (reg == null) return;
    final confirmed = await showConfirmationDialog(
      context,
      title: 'Cancel Registration',
      message:
          'Are you sure you want to cancel your registration for "${_details!.event.title}"? Your ticket will be invalidated.',
      confirmLabel: 'Cancel Registration',
      destructive: true,
    );
    if (!confirmed) return;

    setState(() => _busy = true);
    try {
      await client.registration.cancelRegistration(registrationId: reg.id!);
      _mutated = true;
      if (mounted) {
        showAppSnackBar(context, 'Registration cancelled.');
      }
      await _load();
    } catch (e) {
      if (mounted) {
        showAppSnackBar(context, formatErrorMessage(e), isError: true);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final details = _details;
    final currentUser = widget.controller.currentUser;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.of(context).pop(_mutated);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Event Details'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(_mutated),
          ),
          actions: [
            IconButton(
              tooltip: 'Refresh',
              onPressed: _load,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? ErrorStateView(message: _error!, onRetry: _load)
            : details == null
            ? const SizedBox.shrink()
            : _buildContent(details, currentUser),
      ),
    );
  }

  Widget _buildContent(EventDetailsView details, UserProfile? currentUser) {
    final event = details.event;
    final now = DateTime.now().toUtc();
    final isOwner = currentUser != null && currentUser.id == event.organizerId;
    final isOrganizerRole = currentUser?.role == UserRole.organizer;
    final deadlinePassed = now.isAfter(event.registrationDeadline.toUtc());
    final isFull = details.availableSeats <= 0;
    final isCancelled = event.status == EventStatus.cancelled;
    final isDraft = event.status == EventStatus.draft;
    final canRegister =
        !isOrganizerRole &&
        !details.isRegistered &&
        !isCancelled &&
        !isDraft &&
        !deadlinePassed &&
        !isFull;

    String? disabledReason;
    if (isCancelled) {
      disabledReason = 'This event has been cancelled.';
    } else if (isDraft) {
      disabledReason = 'This event is currently in draft mode.';
    } else if (deadlinePassed) {
      disabledReason = 'Registration deadline has passed.';
    } else if (isFull) {
      disabledReason = 'All registration slots are filled.';
    } else if (isOrganizerRole && !isOwner) {
      disabledReason = 'Switch to a participant account to register.';
    }

    final fillRatio = event.capacity > 0
        ? (event.registeredCount / event.capacity).clamp(0.0, 1.0)
        : 0.0;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: ResponsiveContainer(
              maxWidth: 880,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EventBannerImage(
                    bannerUrl: event.bannerUrl,
                    category: event.category,
                    height: 240,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      StatusBadge.eventStatus(event.status),
                      StatusBadge(
                        label: event.category,
                        color: AppColors.navy,
                        backgroundColor: AppColors.indigoSoft,
                        icon: Icons.label_outline,
                      ),
                      StatusBadge(
                        label: event.eventType == EventType.online
                            ? 'Online Event'
                            : 'In-Person Event',
                        color: AppColors.textPrimary,
                        backgroundColor: AppColors.border.withValues(alpha: 0.5),
                        icon: event.eventType == EventType.online
                            ? Icons.videocam_outlined
                            : Icons.place_outlined,
                      ),
                      if (details.isRegistered)
                        const StatusBadge(
                          label: 'You are Registered',
                          color: AppColors.success,
                          backgroundColor: AppColors.successBg,
                          icon: Icons.check_circle,
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _DetailRow(
                            icon: Icons.calendar_today_outlined,
                            title: 'Start & End Time',
                            value:
                                '${kDateTimeFormatter.format(event.startTime.toLocal())}\nEnds ${kDateTimeFormatter.format(event.endTime.toLocal())}',
                          ),
                          const Divider(height: 22),
                          _DetailRow(
                            icon: Icons.timer_outlined,
                            title: 'Registration Deadline',
                            value: kDateTimeFormatter.format(
                              event.registrationDeadline.toLocal(),
                            ),
                          ),
                          const Divider(height: 22),
                          _DetailRow(
                            icon: event.eventType == EventType.online
                                ? Icons.videocam_outlined
                                : Icons.location_on_outlined,
                            title: event.eventType == EventType.online
                                ? 'Platform & Access'
                                : 'Venue & Location',
                            value: '${event.venue}\n${event.location}',
                          ),
                          if (event.meetingUrl != null &&
                              (details.isRegistered || isOwner)) ...[
                            const Divider(height: 22),
                            _DetailRow(
                              icon: Icons.link,
                              title: 'Meeting Link',
                              value: event.meetingUrl!,
                            ),
                          ],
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Registration Availability',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                '${details.availableSeats} of ${event.capacity} slots available',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: isFull
                                      ? AppColors.error
                                      : AppColors.navy,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: fillRatio,
                              minHeight: 8,
                              backgroundColor: AppColors.indigoSoft,
                              color: isFull ? AppColors.error : AppColors.navy,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${event.registeredCount} confirmed participants',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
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
                            'About This Event',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            event.description,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.6,
                              color: AppColors.textSecondary,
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
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: AppColors.indigoSoft,
                            child: Text(
                              details.organizerName.isNotEmpty
                                  ? details.organizerName[0].toUpperCase()
                                  : 'O',
                              style: const TextStyle(
                                color: AppColors.navy,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Organized By',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                                Text(
                                  details.organizerName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                                if (details.organizerOrganization != null)
                                  Text(
                                    details.organizerOrganization!,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                if (details.organizerBio != null) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    details.organizerBio!,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          padding: const EdgeInsets.all(16),
          child: SafeArea(
            top: false,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: isOwner
                  ? Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final updated = await Navigator.of(context)
                                  .push<bool>(
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          EditEventScreen(event: event),
                                    ),
                                  );
                              if (updated == true) {
                                _mutated = true;
                                _load();
                              }
                            },
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Edit Event'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => ManageParticipantsScreen(
                                    event: event,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.people_outline),
                            label: const Text('Manage Participants'),
                          ),
                        ),
                      ],
                    )
                  : details.isRegistered
                  ? Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _busy ? null : _cancelRegistration,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.error,
                              side: const BorderSide(color: AppColors.error),
                            ),
                            child: const Text('Cancel Registration'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: details.myTicket == null
                                ? null
                                : () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => TicketDetailScreen(
                                          item: RegistrationWithTicket(
                                            registration:
                                                details.myRegistration!,
                                            event: event,
                                            ticket: details.myTicket,
                                            organizerName:
                                                details.organizerName,
                                            participantName:
                                                currentUser?.fullName ?? '',
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                            icon: const Icon(Icons.qr_code_2),
                            label: const Text('View My Ticket'),
                          ),
                        ),
                      ],
                    )
                  : SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: canRegister && !_busy
                            ? () async {
                                final registered = await Navigator.of(context)
                                    .push<bool>(
                                      MaterialPageRoute(
                                        builder: (_) => EventRegistrationScreen(
                                          details: details,
                                          controller: widget.controller,
                                        ),
                                      ),
                                    );
                                if (registered == true) {
                                  _mutated = true;
                                  _load();
                                }
                              }
                            : null,
                        child: Text(
                          canRegister
                              ? 'Register for Event'
                              : (disabledReason ?? 'Registration Unavailable'),
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.navy),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
