// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell_screen.dart';
import 'screens/splash_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const EventRegistrationApp());
}

class EventRegistrationApp extends StatefulWidget {
  const EventRegistrationApp({super.key});

  @override
  State<EventRegistrationApp> createState() => _EventRegistrationAppState();
}

class _EventRegistrationAppState extends State<EventRegistrationApp> {
  final AppSessionController _controller = AppSessionController();

  @override
  void initState() {
    super.initState();
    _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final Widget home;
        if (!_controller.isInitialized) {
          home = SplashScreen(controller: _controller);
        } else if (!_controller.isAuthenticated) {
          home = LoginScreen(controller: _controller);
        } else {
          home = MainShellScreen(controller: _controller);
        }

        return MaterialApp(
          title: 'EventHub — Event Registration & Management',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          home: home,
        );
      },
    );
  }
}
