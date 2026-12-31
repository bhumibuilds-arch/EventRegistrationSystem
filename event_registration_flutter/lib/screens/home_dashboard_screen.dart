import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'event_details_screen.dart';

class HomeDashboardScreen extends StatefulWidget {
  final AppSessionController controller;
  final void Function(int tabIndex) onSwitchTab;

  const HomeDashboardScreen({
    super.key,
    required this.controller,
    required this.onSwitchTab,
  });

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  bool _loading = true;
  String? _error;
  List<EventDetailsView> _upcoming = [];
  List<EventDetailsView> _newest = [];
  List<RegistrationWithTicket> _registrations = [];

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
      final results = await Future.wait([
        client.event.listEvents(upcomingOnly: true, newestFirst: false),
        client.event.listEvents(upcomingOnly: true, newestFirst: true),
        client.registration.getMyRegistrations(),
      ]);
      if (!mounted) return;
      setState(() {
        _upcoming = results[0] as List<EventDetailsView>;
        _newest = results[1] as List<EventDetailsView>;
        _registrations = results[2] as List<RegistrationWithTicket>;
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

  Future<void> _openEvent(EventDetailsView item) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => EventDetailsScreen(
          eventId: item.event.id!,
          controller: widget.controller,
        ),
      ),
    );
    if (changed == true) {
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.controller.currentUser;
    final confirmedCount = _registrations
        .where((r) => r.registration.status == RegistrationStatus.confirmed)
        .length;
    final activeTickets = _registrations
        .where(
          (r) =>
              r.ticket != null && r.ticket!.status == TicketStatus.valid,
        )
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('EventHub'),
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
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                children: [
                  ResponsiveContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome back, ${user?.fullName ?? 'Guest'}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Discover upcoming workshops, conferences, and community meetups.',
                                style: TextStyle(
                                  color: Color(0xFFDCE7FF),
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                  _SummaryPill(
                                    label: 'Upcoming Events',
                                    value: '${_upcoming.length}',
                                    onTap: () => widget.onSwitchTab(1),
                                  ),
                                  _SummaryPill(
                                    label: 'My Registrations',
                                    value: '$confirmedCount',
                                    onTap: () => widget.onSwitchTab(2),
                                  ),
                                  _SummaryPill(
                                    label: 'Active Tickets',
                                    value: '$activeTickets',
                                    onTap: () => widget.onSwitchTab(3),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Newest Events',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            TextButton(
                              onPressed: () => widget.onSwitchTab(1),
                              child: const Text('Explore All'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (_newest.isEmpty)
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: EmptyStateView(
                                icon: Icons.event_busy_outlined,
                                title: 'No upcoming events yet',
                                subtitle:
                                    'Check back soon as organizers publish new events.',
                              ),
                            ),
                          )
                        else
                          SizedBox(
                            height: 342,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: _newest.take(6).length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 14),
                              itemBuilder: (context, index) {
                                final item = _newest[index];
                                return SizedBox(
                                  width: 300,
                                  child: EventCard(
                                    item: item,
                                    onTap: () => _openEvent(item),
                                  ),
                                );
                              },
                            ),
                          ),
                        const SizedBox(height: 28),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Upcoming Schedule',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            TextButton(
                              onPressed: () => widget.onSwitchTab(1),
                              child: const Text('Filter & Search'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (_upcoming.isEmpty)
                          const SizedBox.shrink()
                        else
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final crossAxisCount =
                                  constraints.maxWidth >= 900
                                  ? 3
                                  : constraints.maxWidth >= 600
                                  ? 2
                                  : 1;
                              if (crossAxisCount == 1) {
                                return Column(
                                  children: _upcoming
                                      .take(6)
                                      .map(
                                        (e) => Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 14,
                                          ),
                                          child: EventCard(
                                            item: e,
                                            onTap: () => _openEvent(e),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                );
                              }
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _upcoming.take(6).length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: crossAxisCount,
                                      mainAxisSpacing: 14,
                                      crossAxisSpacing: 14,
                                      mainAxisExtent: 342,
                                    ),
                                itemBuilder: (_, idx) {
                                  final item = _upcoming[idx];
                                  return EventCard(
                                    item: item,
                                    onTap: () => _openEvent(item),
                                  );
                                },
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;

  const _SummaryPill({
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFFDCE7FF),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
