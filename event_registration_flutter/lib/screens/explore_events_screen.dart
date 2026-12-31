import 'dart:async';

import 'package:event_registration_client/event_registration_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'event_details_screen.dart';

enum _DatePreset { any, today, thisWeek, thisMonth, custom }

class ExploreEventsScreen extends StatefulWidget {
  final AppSessionController controller;
  final void Function(int tabIndex) onSwitchTab;

  const ExploreEventsScreen({
    super.key,
    required this.controller,
    required this.onSwitchTab,
  });

  @override
  State<ExploreEventsScreen> createState() => _ExploreEventsScreenState();
}

class _ExploreEventsScreenState extends State<ExploreEventsScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  bool _loading = true;
  String? _error;
  List<String> _categories = ['All'];
  List<EventDetailsView> _events = [];

  String _selectedCategory = 'All';
  EventType? _selectedType;
  _DatePreset _datePreset = _DatePreset.any;
  DateTimeRange? _customRange;
  bool _newestFirst = false;

  @override
  void initState() {
    super.initState();
    _initLoad();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _initLoad() async {
    try {
      final cats = await client.event.getCategories();
      if (mounted) {
        setState(() {
          _categories = ['All', ...cats];
        });
      }
    } catch (_) {}
    await _fetchEvents();
  }

  ({DateTime? after, DateTime? before}) _resolveDateBounds() {
    final now = DateTime.now();
    switch (_datePreset) {
      case _DatePreset.any:
        return (after: null, before: null);
      case _DatePreset.today:
        final start = DateTime(now.year, now.month, now.day);
        final end = start.add(const Duration(days: 1)).subtract(
          const Duration(milliseconds: 1),
        );
        return (after: start, before: end);
      case _DatePreset.thisWeek:
        final start = DateTime(now.year, now.month, now.day);
        return (after: start, before: start.add(const Duration(days: 7)));
      case _DatePreset.thisMonth:
        final start = DateTime(now.year, now.month, now.day);
        return (after: start, before: start.add(const Duration(days: 30)));
      case _DatePreset.custom:
        if (_customRange == null) return (after: null, before: null);
        final start = DateTime(
          _customRange!.start.year,
          _customRange!.start.month,
          _customRange!.start.day,
        );
        final end = DateTime(
          _customRange!.end.year,
          _customRange!.end.month,
          _customRange!.end.day,
          23,
          59,
          59,
        );
        return (after: start, before: end);
    }
  }

  Future<void> _fetchEvents() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final bounds = _resolveDateBounds();
      final list = await client.event.listEvents(
        searchQuery: _searchController.text.trim().isEmpty
            ? null
            : _searchController.text.trim(),
        category: _selectedCategory == 'All' ? null : _selectedCategory,
        eventType: _selectedType,
        startAfter: bounds.after,
        startBefore: bounds.before,
        upcomingOnly: true,
        newestFirst: _newestFirst,
      );
      if (!mounted) return;
      setState(() {
        _events = list;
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

  void _onSearchChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), _fetchEvents);
  }

  Future<void> _pickCustomDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365 * 2)),
      initialDateRange: _customRange,
    );
    if (picked != null) {
      setState(() {
        _datePreset = _DatePreset.custom;
        _customRange = picked;
      });
      _fetchEvents();
    }
  }

  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _selectedCategory = 'All';
      _selectedType = null;
      _datePreset = _DatePreset.any;
      _customRange = null;
      _newestFirst = false;
    });
    _fetchEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Events'),
        actions: [
          PopupMenuButton<bool>(
            tooltip: 'Sort events',
            initialValue: _newestFirst,
            onSelected: (val) {
              setState(() => _newestFirst = val);
              _fetchEvents();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: false, child: Text('Sort: Soonest First')),
              PopupMenuItem(value: true, child: Text('Sort: Newest First')),
            ],
            icon: const Icon(Icons.sort),
          ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: _fetchEvents,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _onSearchChanged,
                    decoration: InputDecoration(
                      hintText: 'Search events by name, venue, or location...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                _fetchEvents();
                              },
                              icon: const Icon(Icons.clear),
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('All Types'),
                        selected: _selectedType == null,
                        onSelected: (_) {
                          setState(() => _selectedType = null);
                          _fetchEvents();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        avatar: const Icon(Icons.place_outlined, size: 16),
                        label: const Text('Offline'),
                        selected: _selectedType == EventType.offline,
                        onSelected: (_) {
                          setState(() => _selectedType = EventType.offline);
                          _fetchEvents();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        avatar: const Icon(Icons.videocam_outlined, size: 16),
                        label: const Text('Online'),
                        selected: _selectedType == EventType.online,
                        onSelected: (_) {
                          setState(() => _selectedType = EventType.online);
                          _fetchEvents();
                        },
                      ),
                      const SizedBox(width: 14),
                      ChoiceChip(
                        label: const Text('Any Date'),
                        selected: _datePreset == _DatePreset.any,
                        onSelected: (_) {
                          setState(() => _datePreset = _DatePreset.any);
                          _fetchEvents();
                        },
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('Today'),
                        selected: _datePreset == _DatePreset.today,
                        onSelected: (_) {
                          setState(() => _datePreset = _DatePreset.today);
                          _fetchEvents();
                        },
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('This Week'),
                        selected: _datePreset == _DatePreset.thisWeek,
                        onSelected: (_) {
                          setState(() => _datePreset = _DatePreset.thisWeek);
                          _fetchEvents();
                        },
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('This Month'),
                        selected: _datePreset == _DatePreset.thisMonth,
                        onSelected: (_) {
                          setState(() => _datePreset = _DatePreset.thisMonth);
                          _fetchEvents();
                        },
                      ),
                      const SizedBox(width: 8),
                      ActionChip(
                        avatar: const Icon(Icons.date_range, size: 16),
                        label: Text(
                          _datePreset == _DatePreset.custom &&
                                  _customRange != null
                              ? '${kDateFormatter.format(_customRange!.start)} - ${kDateFormatter.format(_customRange!.end)}'
                              : 'Custom Dates',
                        ),
                        onPressed: _pickCustomDateRange,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, idx) {
                      final cat = _categories[idx];
                      final selected = _selectedCategory == cat;
                      return ChoiceChip(
                        label: Text(cat),
                        selected: selected,
                        onSelected: (_) {
                          setState(() => _selectedCategory = cat);
                          _fetchEvents();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                ? ErrorStateView(message: _error!, onRetry: _fetchEvents)
                : _events.isEmpty
                ? EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No matching events found',
                    subtitle:
                        'Try broadening your search query or clearing your active filters.',
                    action: OutlinedButton.icon(
                      onPressed: _resetFilters,
                      icon: const Icon(Icons.filter_alt_off),
                      label: const Text('Reset Filters'),
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _fetchEvents,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final cols = constraints.maxWidth >= 960
                            ? 3
                            : constraints.maxWidth >= 620
                            ? 2
                            : 1;
                        return ListView(
                          children: [
                            ResponsiveContainer(
                              child: cols == 1
                                  ? Column(
                                      children: _events
                                          .map(
                                            (item) => Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 14,
                                              ),
                                              child: EventCard(
                                                item: item,
                                                onTap: () => _openEvent(item),
                                              ),
                                            ),
                                          )
                                          .toList(),
                                    )
                                  : GridView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: _events.length,
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: cols,
                                            crossAxisSpacing: 14,
                                            mainAxisSpacing: 14,
                                            mainAxisExtent: 342,
                                          ),
                                      itemBuilder: (_, idx) {
                                        final item = _events[idx];
                                        return EventCard(
                                          item: item,
                                          onTap: () => _openEvent(item),
                                        );
                                      },
                                    ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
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
      _fetchEvents();
    }
  }
}
