import 'dart:typed_data';

import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class EventFormValues {
  final String title;
  final String description;
  final String category;
  final String? bannerUrl;
  final String? bannerStoragePath;
  final String venue;
  final String location;
  final String? meetingUrl;
  final EventType eventType;
  final DateTime startTime;
  final DateTime endTime;
  final DateTime registrationDeadline;
  final int capacity;
  final bool publishImmediately;

  const EventFormValues({
    required this.title,
    required this.description,
    required this.category,
    this.bannerUrl,
    this.bannerStoragePath,
    required this.venue,
    required this.location,
    this.meetingUrl,
    required this.eventType,
    required this.startTime,
    required this.endTime,
    required this.registrationDeadline,
    required this.capacity,
    required this.publishImmediately,
  });
}

class EventFormWidget extends StatefulWidget {
  final Event? existingEvent;
  final String submitLabel;
  final Future<void> Function(EventFormValues values) onSubmit;

  const EventFormWidget({
    super.key,
    this.existingEvent,
    required this.submitLabel,
    required this.onSubmit,
  });

  @override
  State<EventFormWidget> createState() => _EventFormWidgetState();
}

class _EventFormWidgetState extends State<EventFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _bannerUrlController = TextEditingController();
  final _venueController = TextEditingController();
  final _locationController = TextEditingController();
  final _meetingUrlController = TextEditingController();
  final _capacityController = TextEditingController();

  static const List<String> _categories = [
    'Technology',
    'Business',
    'Design',
    'Education',
    'Workshop',
    'Networking',
    'Music',
    'Sports',
    'Community',
    'Other',
  ];

  late String _category;
  late EventType _eventType;
  late DateTime _startTime;
  late DateTime _endTime;
  late DateTime _registrationDeadline;
  bool _publishImmediately = true;
  String? _bannerStoragePath;
  bool _uploadingBanner = false;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final e = widget.existingEvent;
    final now = DateTime.now();
    if (e != null) {
      _titleController.text = e.title;
      _descriptionController.text = e.description;
      _bannerUrlController.text = e.bannerUrl ?? '';
      _bannerStoragePath = e.bannerStoragePath;
      _venueController.text = e.venue;
      _locationController.text = e.location;
      _meetingUrlController.text = e.meetingUrl ?? '';
      _capacityController.text = e.capacity.toString();
      _category = _categories.contains(e.category) ? e.category : 'Other';
      _eventType = e.eventType;
      _startTime = e.startTime.toLocal();
      _endTime = e.endTime.toLocal();
      _registrationDeadline = e.registrationDeadline.toLocal();
      _publishImmediately = e.status == EventStatus.published;
    } else {
      _category = 'Technology';
      _eventType = EventType.offline;
      _startTime = DateTime(now.year, now.month, now.day + 7, 10, 0);
      _endTime = _startTime.add(const Duration(hours: 3));
      _registrationDeadline = _startTime.subtract(const Duration(days: 1));
      _capacityController.text = '100';
      _publishImmediately = true;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _bannerUrlController.dispose();
    _venueController.dispose();
    _locationController.dispose();
    _meetingUrlController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadBanner() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 85,
      );
      if (picked == null) return;

      setState(() {
        _uploadingBanner = true;
        _error = null;
      });

      final bytes = await picked.readAsBytes();
      final byteData = ByteData.sublistView(bytes);
      final fileName = picked.name.isEmpty ? 'banner.jpg' : picked.name;
      final res = await client.event.uploadBanner(
        fileName: fileName,
        data: byteData,
      );

      if (!mounted) return;
      setState(() {
        _bannerUrlController.text = res.url;
        _bannerStoragePath = res.storagePath;
        _uploadingBanner = false;
      });
      showAppSnackBar(context, 'Banner uploaded successfully.');
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _uploadingBanner = false;
        _error = formatErrorMessage(e);
      });
    }
  }

  Future<void> _pickDateTime({
    required DateTime current,
    required ValueChanged<DateTime> onSelected,
  }) async {
    final date = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
    );
    if (time == null || !mounted) return;
    onSelected(
      DateTime(date.year, date.month, date.day, time.hour, time.minute),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_endTime.isAfter(_startTime)) {
      setState(() => _error = 'End time must be after the start time.');
      return;
    }
    if (_registrationDeadline.isAfter(_endTime)) {
      setState(
        () => _error =
            'Registration deadline cannot be after the event end time.',
      );
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      await widget.onSubmit(
        EventFormValues(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          category: _category,
          bannerUrl: _bannerUrlController.text.trim().isEmpty
              ? null
              : _bannerUrlController.text.trim(),
          bannerStoragePath: _bannerStoragePath,
          venue: _venueController.text.trim(),
          location: _locationController.text.trim(),
          meetingUrl: _eventType == EventType.online
              ? (_meetingUrlController.text.trim().isEmpty
                    ? null
                    : _meetingUrlController.text.trim())
              : null,
          eventType: _eventType,
          startTime: _startTime,
          endTime: _endTime,
          registrationDeadline: _registrationDeadline,
          capacity: int.parse(_capacityController.text.trim()),
          publishImmediately: _publishImmediately,
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _error = formatErrorMessage(e));
      }
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCreate = widget.existingEvent == null;
    final minCapacity = widget.existingEvent?.registeredCount ?? 1;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_error != null) ...[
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
            const SizedBox(height: 16),
          ],
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Event Banner',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  const SizedBox(height: 10),
                  EventBannerImage(
                    bannerUrl: _bannerUrlController.text.trim().isEmpty
                        ? null
                        : _bannerUrlController.text.trim(),
                    category: _category,
                    height: 170,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _uploadingBanner
                              ? null
                              : _pickAndUploadBanner,
                          icon: _uploadingBanner
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.upload_file),
                          label: Text(
                            _uploadingBanner
                                ? 'Uploading...'
                                : 'Upload Banner Image',
                          ),
                        ),
                      ),
                      if (_bannerUrlController.text.isNotEmpty) ...[
                        const SizedBox(width: 10),
                        IconButton(
                          tooltip: 'Clear banner',
                          onPressed: () => setState(() {
                            _bannerUrlController.clear();
                            _bannerStoragePath = null;
                          }),
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _bannerUrlController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Or paste Banner Image URL (Optional)',
                      prefixIcon: Icon(Icons.image_outlined),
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
                    'Basic Details',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Event Title',
                      hintText: 'e.g., Flutter & Serverpod Developer Summit',
                    ),
                    validator: (v) => (v?.trim().length ?? 0) < 3
                        ? 'Title must be at least 3 characters.'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: _category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: _categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _category = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      hintText:
                          'Share agenda, speakers, prerequisites, and what attendees will learn...',
                    ),
                    validator: (v) => (v?.trim().length ?? 0) < 10
                        ? 'Description must be at least 10 characters.'
                        : null,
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
                    'Format & Venue',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<EventType>(
                    segments: const [
                      ButtonSegment(
                        value: EventType.offline,
                        icon: Icon(Icons.place_outlined),
                        label: Text('Offline / In-Person'),
                      ),
                      ButtonSegment(
                        value: EventType.online,
                        icon: Icon(Icons.videocam_outlined),
                        label: Text('Online / Virtual'),
                      ),
                    ],
                    selected: {_eventType},
                    onSelectionChanged: (set) =>
                        setState(() => _eventType = set.first),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _venueController,
                    decoration: InputDecoration(
                      labelText: _eventType == EventType.online
                          ? 'Platform / Room Name'
                          : 'Venue Name',
                      hintText: _eventType == EventType.online
                          ? 'e.g., Zoom Live Stage'
                          : 'e.g., Convention Center Hall A',
                    ),
                    validator: (v) => (v?.trim().isEmpty ?? true)
                        ? 'Venue is required.'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _locationController,
                    decoration: InputDecoration(
                      labelText: _eventType == EventType.online
                          ? 'Region / Timezone Info'
                          : 'City & Full Address',
                      hintText: _eventType == EventType.online
                          ? 'e.g., Global • IST / UTC+5:30'
                          : 'e.g., Indiranagar, Bengaluru',
                    ),
                    validator: (v) => (v?.trim().isEmpty ?? true)
                        ? 'Location is required.'
                        : null,
                  ),
                  if (_eventType == EventType.online) ...[
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _meetingUrlController,
                      decoration: const InputDecoration(
                        labelText: 'Meeting / Stream URL (Optional)',
                        hintText: 'https://meet.example.com/room',
                      ),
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
                  const Text(
                    'Schedule & Capacity',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  const SizedBox(height: 12),
                  _DateTimeTile(
                    label: 'Event Start Time',
                    value: _startTime,
                    onTap: () => _pickDateTime(
                      current: _startTime,
                      onSelected: (dt) => setState(() => _startTime = dt),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _DateTimeTile(
                    label: 'Event End Time',
                    value: _endTime,
                    onTap: () => _pickDateTime(
                      current: _endTime,
                      onSelected: (dt) => setState(() => _endTime = dt),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _DateTimeTile(
                    label: 'Registration Deadline',
                    value: _registrationDeadline,
                    onTap: () => _pickDateTime(
                      current: _registrationDeadline,
                      onSelected: (dt) =>
                          setState(() => _registrationDeadline = dt),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _capacityController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Participant Limit (Capacity)',
                      helperText: widget.existingEvent != null
                          ? 'Minimum allowed: $minCapacity (current confirmed registrations)'
                          : null,
                    ),
                    validator: (v) {
                      final n = int.tryParse(v?.trim() ?? '');
                      if (n == null || n < 1 || n > 100000) {
                        return 'Enter a valid capacity between 1 and 100,000.';
                      }
                      if (n < minCapacity) {
                        return 'Capacity cannot be less than $minCapacity confirmed registrations.';
                      }
                      return null;
                    },
                  ),
                  if (isCreate) ...[
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Publish Immediately'),
                      subtitle: const Text(
                        'Published events are immediately visible to participants.',
                      ),
                      value: _publishImmediately,
                      onChanged: (v) => setState(() => _publishImmediately = v),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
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
                : Text(widget.submitLabel),
          ),
        ],
      ),
    );
  }
}

class _DateTimeTile extends StatelessWidget {
  final String label;
  final DateTime value;
  final VoidCallback onTap;

  const _DateTimeTile({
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  kDateTimeFormatter.format(value),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const Icon(Icons.edit_calendar_outlined, color: AppColors.navy),
          ],
        ),
      ),
    );
  }
}
