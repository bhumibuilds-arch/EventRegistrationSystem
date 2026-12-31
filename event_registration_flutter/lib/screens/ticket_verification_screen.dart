import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class TicketVerificationScreen extends StatefulWidget {
  final int? eventId;
  final String? eventTitle;

  const TicketVerificationScreen({
    super.key,
    this.eventId,
    this.eventTitle,
  });

  @override
  State<TicketVerificationScreen> createState() =>
      _TicketVerificationScreenState();
}

class _TicketVerificationScreenState extends State<TicketVerificationScreen> {
  final _codeController = TextEditingController();
  bool _busy = false;
  bool _scannerOpen = false;
  TicketVerificationResult? _result;
  String? _error;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _lookup({String? overrideCode}) async {
    final code = (overrideCode ?? _codeController.text).trim();
    if (code.isEmpty) {
      setState(() => _error = 'Enter a ticket ID or scan a QR code.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final res = await client.organizer.lookupTicket(
        codeOrQrPayload: code,
        eventId: widget.eventId,
      );
      if (!mounted) return;
      setState(() {
        _result = res;
        _busy = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatErrorMessage(e);
        _busy = false;
      });
    }
  }

  Future<void> _checkIn({
    String? overrideCode,
    String method = 'manual_lookup',
  }) async {
    final code = (overrideCode ?? _codeController.text).trim();
    if (code.isEmpty) {
      setState(() => _error = 'Enter a ticket ID or scan a QR code.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final res = await client.organizer.checkInTicket(
        codeOrQrPayload: code,
        eventId: widget.eventId,
        method: method,
      );
      if (!mounted) return;
      setState(() {
        _result = res;
        _busy = false;
        _scannerOpen = false;
      });
      showAppSnackBar(
        context,
        res.message,
        isError: !res.valid,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = formatErrorMessage(e);
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ticket Verification & Check-In'),
      ),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 720,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.eventTitle != null) ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.indigoSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.event, color: AppColors.navy),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Filtering verification to: ${widget.eventTitle}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Verify Ticket by ID or QR Code',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Enter a Ticket ID (e.g. TKT-XXXX-XXXX) or paste/scan a signed QR code payload.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _codeController,
                        textCapitalization: TextCapitalization.characters,
                        onSubmitted: (_) => _lookup(),
                        decoration: InputDecoration(
                          labelText: 'Ticket ID or QR Payload',
                          hintText: 'TKT-AB12-CD34 or EVREG:v1:...',
                          prefixIcon: const Icon(Icons.confirmation_number_outlined),
                          suffixIcon: _codeController.text.isNotEmpty
                              ? IconButton(
                                  onPressed: () {
                                    _codeController.clear();
                                    setState(() {
                                      _result = null;
                                      _error = null;
                                    });
                                  },
                                  icon: const Icon(Icons.clear),
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          OutlinedButton.icon(
                            onPressed: _busy ? null : () => _lookup(),
                            icon: const Icon(Icons.search),
                            label: const Text('Lookup Status'),
                          ),
                          FilledButton.icon(
                            onPressed: _busy ? null : () => _checkIn(),
                            icon: const Icon(Icons.how_to_reg),
                            label: const Text('Verify & Check In'),
                          ),
                          OutlinedButton.icon(
                            onPressed: _busy
                                ? null
                                : () => setState(
                                    () => _scannerOpen = !_scannerOpen,
                                  ),
                            icon: Icon(
                              _scannerOpen
                                  ? Icons.close
                                  : Icons.qr_code_scanner,
                            ),
                            label: Text(
                              _scannerOpen
                                  ? 'Close Camera Scanner'
                                  : 'Scan QR Camera',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (_scannerOpen) ...[
                const SizedBox(height: 16),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: SizedBox(
                    height: 300,
                    child: MobileScanner(
                      errorBuilder: (context, error, child) {
                        return EmptyStateView(
                          icon: Icons.videocam_off_outlined,
                          title: 'Camera Scanner Unavailable',
                          subtitle:
                              'Camera access is unavailable on this device (${error.errorCode.name}). Use Ticket ID lookup above.',
                        );
                      },
                      onDetect: (capture) {
                        if (_busy) return;
                        final raw = capture.barcodes.firstOrNull?.rawValue;
                        if (raw != null && raw.isNotEmpty) {
                          _codeController.text = raw;
                          _checkIn(overrideCode: raw, method: 'qr_scan');
                        }
                      },
                    ),
                  ),
                ),
              ],
              if (_busy) ...[
                const SizedBox(height: 24),
                const Center(child: CircularProgressIndicator()),
              ],
              if (_error != null) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.errorBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _error!,
                    style: const TextStyle(color: AppColors.error),
                  ),
                ),
              ],
              if (_result != null) ...[
                const SizedBox(height: 18),
                _VerificationResultCard(
                  result: _result!,
                  onConfirmCheckIn: _result!.valid && !_busy
                      ? () => _checkIn(
                          overrideCode: _result!.ticket?.ticketCode,
                          method: 'manual_lookup',
                        )
                      : null,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _VerificationResultCard extends StatelessWidget {
  final TicketVerificationResult result;
  final VoidCallback? onConfirmCheckIn;

  const _VerificationResultCard({
    required this.result,
    this.onConfirmCheckIn,
  });

  @override
  Widget build(BuildContext context) {
    final Color accent;
    final Color bg;
    final IconData icon;

    if (result.valid) {
      accent = AppColors.success;
      bg = AppColors.successBg;
      icon = Icons.verified_rounded;
    } else if (result.alreadyCheckedIn) {
      accent = AppColors.warning;
      bg = AppColors.warningBg;
      icon = Icons.warning_amber_rounded;
    } else {
      accent = AppColors.error;
      bg = AppColors.errorBg;
      icon = Icons.cancel_rounded;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(icon, color: accent, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      result.message,
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (result.ticket != null) ...[
              const SizedBox(height: 16),
              Text(
                'Ticket ID: ${result.ticket!.ticketCode}',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
            ],
            if (result.event != null) ...[
              const SizedBox(height: 6),
              Text('Event: ${result.event!.title}'),
            ],
            if (result.participantName != null) ...[
              const SizedBox(height: 6),
              Text(
                'Participant: ${result.participantName} (${result.participantEmail ?? ''})',
              ),
            ],
            if (result.registration != null) ...[
              const SizedBox(height: 6),
              Text(
                'Registration ID: ${result.registration!.registrationCode}',
              ),
            ],
            if (result.checkIn != null) ...[
              const SizedBox(height: 6),
              Text(
                'Checked In: ${kDateTimeFormatter.format(result.checkIn!.checkedInAt.toLocal())} (${result.checkIn!.method})',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            if (onConfirmCheckIn != null && result.checkIn == null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onConfirmCheckIn,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Confirm Check-In Now'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
