import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'my_tickets_screen.dart';

class MyRegisteredEventsScreen extends StatefulWidget {
  final VoidCallback onOpenTicketsTab;

  const MyRegisteredEventsScreen({
    super.key,
    required this.onOpenTicketsTab,
  });

  @override
  State<MyRegisteredEventsScreen> createState() =>
      _MyRegisteredEventsScreenState();
}

class _MyRegisteredEventsScreenState extends State<MyRegisteredEventsScreen> {
  bool _loading = true;
  String? _error;
  List<RegistrationWithTicket> _items = [];
  RegistrationStatus? _filter;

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
      final list = await client.registration.getMyRegistrations();
      if (!mounted) return;
      setState(() {
        _items = list;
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

  Future<void> _cancel(RegistrationWithTicket item) async {
    final confirmed = await showConfirmationDialog(
      context,
      title: 'Cancel Registration',
      message:
          'Cancel your registration (${item.registration.registrationCode}) for "${item.event.title}"?',
      confirmLabel: 'Cancel Registration',
      destructive: true,
    );
    if (!confirmed) return;

    try {
      await client.registration.cancelRegistration(
        registrationId: item.registration.id!,
      );
      if (mounted) {
        showAppSnackBar(context, 'Registration cancelled successfully.');
      }
      await _load();
    } catch (e) {
      if (mounted) {
        showAppSnackBar(context, formatErrorMessage(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filter == null
        ? _items
        : _items.where((i) => i.registration.status == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Registered Events'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppColors.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: Text('All (${_items.length})'),
                  selected: _filter == null,
                  onSelected: (_) => setState(() => _filter = null),
                ),
                ChoiceChip(
                  label: const Text('Confirmed'),
                  selected: _filter == RegistrationStatus.confirmed,
                  onSelected: (_) =>
                      setState(() => _filter = RegistrationStatus.confirmed),
                ),
                ChoiceChip(
                  label: const Text('Cancelled'),
                  selected: _filter == RegistrationStatus.cancelled,
                  onSelected: (_) =>
                      setState(() => _filter = RegistrationStatus.cancelled),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                ? ErrorStateView(message: _error!, onRetry: _load)
                : filtered.isEmpty
                ? const EmptyStateView(
                    icon: Icons.event_available_outlined,
                    title: 'No registrations found',
                    subtitle:
                        'Explore upcoming events and register to reserve your seat.',
                  )
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView(
                      children: [
                        ResponsiveContainer(
                          maxWidth: 880,
                          child: Column(
                            children: filtered.map((item) {
                              final reg = item.registration;
                              final event = item.event;
                              final isConfirmed =
                                  reg.status == RegistrationStatus.confirmed;
                              final isUsed =
                                  item.ticket?.status == TicketStatus.used;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              width: 88,
                                              child: EventBannerImage(
                                                bannerUrl: event.bannerUrl,
                                                category: event.category,
                                                height: 70,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                            const SizedBox(width: 14),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    event.title,
                                                    style: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    kDateTimeFormatter.format(
                                                      event.startTime.toLocal(),
                                                    ),
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      color: AppColors
                                                          .textSecondary,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    '${event.venue} • ${event.location}',
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      color: AppColors
                                                          .textSecondary,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 8,
                                          children: [
                                            StatusBadge.registrationStatus(
                                              reg.status,
                                            ),
                                            if (item.ticket != null)
                                              StatusBadge.ticketStatus(
                                                item.ticket!.status,
                                              ),
                                            StatusBadge(
                                              label:
                                                  'ID: ${reg.registrationCode}',
                                              color: AppColors.navy,
                                              backgroundColor:
                                                  AppColors.indigoSoft,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            if (isConfirmed && !isUsed)
                                              TextButton(
                                                onPressed: () => _cancel(item),
                                                style: TextButton.styleFrom(
                                                  foregroundColor:
                                                      AppColors.error,
                                                ),
                                                child: const Text(
                                                  'Cancel Registration',
                                                ),
                                              ),
                                            const SizedBox(width: 8),
                                            if (item.ticket != null &&
                                                isConfirmed)
                                              FilledButton.icon(
                                                onPressed: () {
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          TicketDetailScreen(
                                                            item: item,
                                                          ),
                                                    ),
                                                  );
                                                },
                                                icon: const Icon(
                                                  Icons.qr_code_2,
                                                  size: 18,
                                                ),
                                                label: const Text('View Ticket'),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
