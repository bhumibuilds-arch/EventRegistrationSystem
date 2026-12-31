// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/app_state.dart';
import 'explore_events_screen.dart';
import 'home_dashboard_screen.dart';
import 'my_registered_events_screen.dart';
import 'my_tickets_screen.dart';
import 'organizer_dashboard_screen.dart';
import 'profile_settings_screen.dart';
import 'ticket_verification_screen.dart';

class MainShellScreen extends StatefulWidget {
  final AppSessionController controller;

  const MainShellScreen({super.key, required this.controller});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isOrganizer = widget.controller.isOrganizer;

    final pages = isOrganizer
        ? <Widget>[
            OrganizerDashboardScreen(controller: widget.controller),
            ExploreEventsScreen(
              controller: widget.controller,
              onSwitchTab: (idx) => setState(() => _selectedIndex = idx),
            ),
            const TicketVerificationScreen(),
            ProfileSettingsScreen(controller: widget.controller),
          ]
        : <Widget>[
            HomeDashboardScreen(
              controller: widget.controller,
              onSwitchTab: (idx) => setState(() => _selectedIndex = idx),
            ),
            ExploreEventsScreen(
              controller: widget.controller,
              onSwitchTab: (idx) => setState(() => _selectedIndex = idx),
            ),
            MyRegisteredEventsScreen(
              onOpenTicketsTab: () => setState(() => _selectedIndex = 3),
            ),
            const MyTicketsScreen(),
            ProfileSettingsScreen(controller: widget.controller),
          ];

    final destinations = isOrganizer
        ? const <NavigationDestination>[
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.qr_code_scanner_outlined),
              selectedIcon: Icon(Icons.qr_code_scanner),
              label: 'Verify',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ]
        : const <NavigationDestination>[
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.event_available_outlined),
              selectedIcon: Icon(Icons.event_available),
              label: 'Registered',
            ),
            NavigationDestination(
              icon: Icon(Icons.confirmation_number_outlined),
              selectedIcon: Icon(Icons.confirmation_number),
              label: 'Tickets',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ];

    final safeIndex = _selectedIndex.clamp(0, pages.length - 1);

    return Scaffold(
      body: IndexedStack(index: safeIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: safeIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: destinations,
      ),
    );
  }
}
