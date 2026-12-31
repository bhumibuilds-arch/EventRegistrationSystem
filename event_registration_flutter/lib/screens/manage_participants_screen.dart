import 'dart:async';

import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'ticket_verification_screen.dart';

class ManageParticipantsScreen extends StatefulWidget {
  final Event event;

  const ManageParticipantsScreen({super.key, required this.event});

  @override
  State<ManageParticipantsScreen> createState() =>
      _ManageParticipantsScreenState();
}

class _ManageParticipantsScreenState extends State<ManageParticipantsScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;
  bool _loading = true;
  String? _error;
  RegistrationStatus? _statusFilter;
  List<ParticipantRecord> _participants = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await client.organizer.getEventParticipants(
        eventId: widget.event.id!,
        statusFilter: _statusFilter,
        searchQuery: _searchController.text.trim().isEmpty
            ? null
            : _searchController.text.trim(),
      );
      if (!mounted) return;
      setState(() {
        _participants = list;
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

  Future<void> _checkInParticipant(ParticipantRecord record) async {
    final code = record.ticketCode;
    if (code == null) return;
    try {
      final res = await client.organizer.checkInTicket(
        codeOrQrPayload: code,
        eventId: widget.event.id,
        method: 'manual_lookup',
      );
      if (mounted) {
        showAppSnackBar(
          context,
          res.message,
          isError: !res.valid,
        );
      }
      await _load();
    } catch (e) {
      if (mounted) {
        showAppSnackBar(context, formatErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _cancelParticipant(ParticipantRecord record) async {
    final confirmed = await showConfirmationDialog(
      context,
      title: 'Cancel Participant Registration',
      message:
          'Cancel ${record.participantName}\'s registration (${record.registration.registrationCode})? This will free up a seat and invalidate their ticket.',
      confirmLabel: 'Cancel Registration',
      destructive: true,
    );
    if (!confirmed) return;

    try {
      await client.organizer.cancelParticipantRegistration(
        registrationId: record.registration.id!,
      );
      if (mounted) {
        showAppSnackBar(context, 'Participant registration cancelled.');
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
    final confirmedCount = _participants
        .where((p) => p.registration.status == RegistrationStatus.confirmed)
        .length;
    final checkedInCount =
        _participants.where((p) => p.checkedInAt != null).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Participants'),
        actions: [
          IconButton(
            tooltip: 'Scan / Verify Tickets',
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TicketVerificationScreen(
                    eventId: widget.event.id,
                    eventTitle: widget.event.title,
                  ),
                ),
              );
              _load();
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
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppColors.surface,
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.event.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      Text(
                        'Confirmed: $confirmedCount / ${widget.event.capacity}',
                        style: const TextStyle(
                          color: AppColors.navy,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Checked In: $checkedInCount',
                        style: const TextStyle(
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _searchController,
                    onChanged: (_) {
                      _debounce?.cancel();
                      _debounce = Timer(
                        const Duration(milliseconds: 300),
                        _load,
                      );
                    },
                    decoration: const InputDecoration(
                      hintText:
                          'Search by name, email, registration ID, or ticket ID...',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('All'),
                        selected: _statusFilter == null,
                        onSelected: (_) {
                          setState(() => _statusFilter = null);
                          _load();
                        },
                      ),
                      ChoiceChip(
                        label: const Text('Confirmed'),
                        selected:
                            _statusFilter == RegistrationStatus.confirmed,
                        onSelected: (_) {
                          setState(
                            () => _statusFilter = RegistrationStatus.confirmed,
                          );
                          _load();
                        },
                      ),
                      ChoiceChip(
                        label: const Text('Cancelled'),
                        selected:
                            _statusFilter == RegistrationStatus.cancelled,
                        onSelected: (_) {
                          setState(
                            () => _statusFilter = RegistrationStatus.cancelled,
                          );
                          _load();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                ? ErrorStateView(message: _error!, onRetry: _load)
                : _participants.isEmpty
                ? const EmptyStateView(
                    icon: Icons.people_outline,
                    title: 'No participants found',
                    subtitle:
                        'Participants who register for this event will appear here.',
                  )
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView(
                      children: [
                        ResponsiveContainer(
                          maxWidth: 1000,
                          child: Column(
                            children: _participants.map((record) {
                              final reg = record.registration;
                              final isConfirmed =
                                  reg.status == RegistrationStatus.confirmed;
                              final isValidTicket =
                                  record.ticketStatus == TicketStatus.valid;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            CircleAvatar(
                                              backgroundColor:
                                                  AppColors.indigoSoft,
                                              child: Text(
                                                record.participantName
                                                        .isNotEmpty
                                                    ? record.participantName[0]
                                                          .toUpperCase()
                                                    : 'P',
                                                style: const TextStyle(
                                                  color: AppColors.navy,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    record.participantName,
                                                    style: const TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                  Text(
                                                    record.participantEmail,
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      color: AppColors
                                                          .textSecondary,
                                                    ),
                                                  ),
                                                  if (record.participantPhone !=
                                                      null)
                                                    Text(
                                                      record.participantPhone!,
                                                      style: const TextStyle(
                                                        fontSize: 12,
                                                        color:
                                                            AppColors.textMuted,
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                            StatusBadge.registrationStatus(
                                              reg.status,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 6,
                                          children: [
                                            StatusBadge(
                                              label:
                                                  'Reg: ${reg.registrationCode}',
                                              color: AppColors.navy,
                                              backgroundColor:
                                                  AppColors.indigoSoft,
                                            ),
                                            if (record.ticketCode != null)
                                              StatusBadge(
                                                label:
                                                    'Ticket: ${record.ticketCode}',
                                                color: AppColors.indigo,
                                                backgroundColor:
                                                    AppColors.indigoSoft,
                                              ),
                                            if (record.ticketStatus != null)
                                              StatusBadge.ticketStatus(
                                                record.ticketStatus!,
                                              ),
                                          ],
                                        ),
                                        if (record.checkedInAt != null) ...[
                                          const SizedBox(height: 8),
                                          Text(
                                            'Checked in: ${kDateTimeFormatter.format(record.checkedInAt!.toLocal())}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppColors.success,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                        if (isConfirmed) ...[
                                          const SizedBox(height: 10),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              if (isValidTicket)
                                                TextButton(
                                                  onPressed: () =>
                                                      _cancelParticipant(
                                                        record,
                                                      ),
                                                  style: TextButton.styleFrom(
                                                    foregroundColor:
                                                        AppColors.error,
                                                  ),
                                                  child: const Text(
                                                    'Cancel Registration',
                                                  ),
                                                ),
                                              if (isValidTicket) ...[
                                                const SizedBox(width: 8),
                                                FilledButton.icon(
                                                  onPressed: () =>
                                                      _checkInParticipant(
                                                        record,
                                                      ),
                                                  icon: const Icon(
                                                    Icons.check,
                                                    size: 18,
                                                  ),
                                                  label: const Text('Check In'),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ],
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
