import 'dart:math';

import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'create_event_screen.dart';
import 'edit_event_screen.dart';
import 'manage_participants_screen.dart';
import 'ticket_verification_screen.dart';

class OrganizerDashboardScreen extends StatefulWidget {
  final AppSessionController controller;

  const OrganizerDashboardScreen({super.key, required this.controller});

  @override
  State<OrganizerDashboardScreen> createState() =>
      _OrganizerDashboardScreenState();
}

class _OrganizerDashboardScreenState extends State<OrganizerDashboardScreen> {
  bool _loading = true;
  String? _error;
  OrganizerDashboardStats? _stats;
  EventStatus? _eventStatusFilter;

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
      final res = await client.organizer.getDashboardStats();
      if (!mounted) return;
      setState(() {
        _stats = res;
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

  Future<void> _createEvent() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const CreateEventScreen()),
    );
    if (created == true) {
      _load();
    }
  }

  Future<void> _editEvent(Event event) async {
    final updated = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => EditEventScreen(event: event)),
    );
    if (updated == true) {
      _load();
    }
  }

  Future<void> _updateStatus(Event event, EventStatus status) async {
    if (status == EventStatus.cancelled) {
      final confirmed = await showConfirmationDialog(
        context,
        title: 'Cancel Event',
        message:
            'Cancel "${event.title}"? Registered participants will no longer be able to check in and new registrations will be blocked.',
        confirmLabel: 'Cancel Event',
        destructive: true,
      );
      if (!confirmed) return;
    }

    try {
      await client.event.updateEventStatus(
        eventId: event.id!,
        status: status,
      );
      if (mounted) {
        showAppSnackBar(context, 'Event status updated to ${status.name}.');
      }
      _load();
    } catch (e) {
      if (mounted) {
        showAppSnackBar(context, formatErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _deleteEvent(Event event) async {
    final confirmed = await showConfirmationDialog(
      context,
      title: 'Delete Event',
      message:
          'Permanently delete "${event.title}"? All registrations and tickets for this event will also be removed.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed) return;

    try {
      await client.event.deleteEvent(eventId: event.id!);
      if (mounted) {
        showAppSnackBar(context, 'Event deleted.');
      }
      _load();
    } catch (e) {
      if (mounted) {
        showAppSnackBar(context, formatErrorMessage(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final stats = _stats;
    final filteredEvents = stats == null
        ? <Event>[]
        : (_eventStatusFilter == null
              ? stats.events
              : stats.events
                    .where((e) => e.status == _eventStatusFilter)
                    .toList());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Organizer Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Verify Ticket',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const TicketVerificationScreen(),
                ),
              );
            },
            icon: const Icon(Icons.qr_code_scanner),
          ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createEvent,
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Create Event'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? ErrorStateView(message: _error!, onRetry: _load)
          : stats == null
          ? const SizedBox.shrink()
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.only(bottom: 84),
                children: [
                  ResponsiveContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildStatsGrid(stats),
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'My Events',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Wrap(
                              spacing: 8,
                              children: [
                                ChoiceChip(
                                  label: Text('All (${stats.totalEvents})'),
                                  selected: _eventStatusFilter == null,
                                  onSelected: (_) =>
                                      setState(() => _eventStatusFilter = null),
                                ),
                                ChoiceChip(
                                  label: Text(
                                    'Published (${stats.publishedEvents})',
                                  ),
                                  selected:
                                      _eventStatusFilter ==
                                      EventStatus.published,
                                  onSelected: (_) => setState(
                                    () => _eventStatusFilter =
                                        EventStatus.published,
                                  ),
                                ),
                                ChoiceChip(
                                  label: Text('Draft (${stats.draftEvents})'),
                                  selected:
                                      _eventStatusFilter == EventStatus.draft,
                                  onSelected: (_) => setState(
                                    () =>
                                        _eventStatusFilter = EventStatus.draft,
                                  ),
                                ),
                                ChoiceChip(
                                  label: Text(
                                    'Cancelled (${stats.cancelledEvents})',
                                  ),
                                  selected:
                                      _eventStatusFilter ==
                                      EventStatus.cancelled,
                                  onSelected: (_) => setState(
                                    () => _eventStatusFilter =
                                        EventStatus.cancelled,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (filteredEvents.isEmpty)
                          Card(
                            child: EmptyStateView(
                              icon: Icons.event_note_outlined,
                              title: 'No events in this view',
                              subtitle:
                                  'Create your first event to start accepting registrations.',
                              action: FilledButton.icon(
                                onPressed: _createEvent,
                                icon: const Icon(Icons.add),
                                label: const Text('Create Event'),
                              ),
                            ),
                          )
                        else
                          ...filteredEvents.map(
                            (event) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: _OrganizerEventCard(
                                event: event,
                                onEdit: () => _editEvent(event),
                                onManageParticipants: () async {
                                  await Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => ManageParticipantsScreen(
                                        event: event,
                                      ),
                                    ),
                                  );
                                  _load();
                                },
                                onVerifyTickets: () async {
                                  await Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => TicketVerificationScreen(
                                        eventId: event.id,
                                        eventTitle: event.title,
                                      ),
                                    ),
                                  );
                                  _load();
                                },
                                onTogglePublish: () => _updateStatus(
                                  event,
                                  event.status == EventStatus.published
                                      ? EventStatus.draft
                                      : EventStatus.published,
                                ),
                                onCancel: () => _updateStatus(
                                  event,
                                  EventStatus.cancelled,
                                ),
                                onDelete: () => _deleteEvent(event),
                              ),
                            ),
                          ),
                        if (stats.recentRegistrations.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          const Text(
                            'Recent Registrations',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Card(
                            child: Column(
                              children: stats.recentRegistrations
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                    final idx = entry.key;
                                    final r = entry.value;
                                    return Column(
                                      children: [
                                        ListTile(
                                          leading: CircleAvatar(
                                            backgroundColor:
                                                AppColors.indigoSoft,
                                            child: Text(
                                              r.participantName.isNotEmpty
                                                  ? r.participantName[0]
                                                        .toUpperCase()
                                                  : 'P',
                                              style: const TextStyle(
                                                color: AppColors.navy,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          title: Text(
                                            r.participantName,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          subtitle: Text(
                                            '${r.registration.registrationCode} • ${kDateTimeFormatter.format(r.registration.registeredAt.toLocal())}',
                                          ),
                                          trailing:
                                              StatusBadge.registrationStatus(
                                                r.registration.status,
                                              ),
                                        ),
                                        if (idx <
                                            stats.recentRegistrations.length -
                                                1)
                                          const Divider(height: 1),
                                      ],
                                    );
                                  })
                                  .toList(),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildStatsGrid(OrganizerDashboardStats stats) {
    final cards = [
      _StatMetric(
        label: 'Total Events',
        value: '${stats.totalEvents}',
        icon: Icons.event_outlined,
        color: AppColors.navy,
      ),
      _StatMetric(
        label: 'Upcoming Events',
        value: '${stats.upcomingEvents}',
        icon: Icons.upcoming_outlined,
        color: AppColors.indigo,
      ),
      _StatMetric(
        label: 'Confirmed Regs',
        value: '${stats.confirmedRegistrations}',
        icon: Icons.how_to_reg_outlined,
        color: AppColors.success,
      ),
      _StatMetric(
        label: 'Available Seats',
        value: '${stats.availableSeats}',
        icon: Icons.event_seat_outlined,
        color: AppColors.info,
      ),
      _StatMetric(
        label: 'Cancelled Regs',
        value: '${stats.cancelledRegistrations}',
        icon: Icons.cancel_outlined,
        color: AppColors.error,
      ),
      _StatMetric(
        label: 'Checked In',
        value: '${stats.checkedInCount}',
        icon: Icons.qr_code_2,
        color: AppColors.warning,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth >= 900
            ? 3
            : constraints.maxWidth >= 520
            ? 2
            : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 96,
          ),
          itemBuilder: (_, idx) {
            final item = cards[idx];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: item.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(item.icon, color: item.color, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.value,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _StatMetric {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  _StatMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class _OrganizerEventCard extends StatelessWidget {
  final Event event;
  final VoidCallback onEdit;
  final VoidCallback onManageParticipants;
  final VoidCallback onVerifyTickets;
  final VoidCallback onTogglePublish;
  final VoidCallback onCancel;
  final VoidCallback onDelete;

  const _OrganizerEventCard({
    required this.event,
    required this.onEdit,
    required this.onManageParticipants,
    required this.onVerifyTickets,
    required this.onTogglePublish,
    required this.onCancel,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final available = max(0, event.capacity - event.registeredCount);
    final fill = event.capacity > 0
        ? (event.registeredCount / event.capacity).clamp(0.0, 1.0)
        : 0.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 92,
                  child: EventBannerImage(
                    bannerUrl: event.bannerUrl,
                    category: event.category,
                    height: 74,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          StatusBadge.eventStatus(event.status),
                          StatusBadge(
                            label: event.category,
                            color: AppColors.navy,
                            backgroundColor: AppColors.indigoSoft,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        event.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${kDateTimeFormatter.format(event.startTime.toLocal())} • ${event.venue}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        onEdit();
                      case 'toggle':
                        onTogglePublish();
                      case 'cancel':
                        onCancel();
                      case 'delete':
                        onDelete();
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'edit', child: Text('Edit Event')),
                    if (event.status != EventStatus.cancelled)
                      PopupMenuItem(
                        value: 'toggle',
                        child: Text(
                          event.status == EventStatus.published
                              ? 'Unpublish (Move to Draft)'
                              : 'Publish Event',
                        ),
                      ),
                    if (event.status != EventStatus.cancelled)
                      const PopupMenuItem(
                        value: 'cancel',
                        child: Text('Cancel Event'),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text(
                        'Delete Event',
                        style: TextStyle(color: AppColors.error),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${event.registeredCount} / ${event.capacity} registered',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '$available seats available',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: fill,
                minHeight: 7,
                backgroundColor: AppColors.indigoSoft,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: onManageParticipants,
                  icon: const Icon(Icons.people_outline, size: 18),
                  label: const Text('Participants'),
                ),
                OutlinedButton.icon(
                  onPressed: onVerifyTickets,
                  icon: const Icon(Icons.qr_code_scanner, size: 18),
                  label: const Text('Verify Tickets'),
                ),
                TextButton.icon(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
