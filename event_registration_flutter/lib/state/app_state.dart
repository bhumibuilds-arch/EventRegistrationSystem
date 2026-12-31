import 'dart:async';

import 'package:event_registration_client/event_registration_client.dart';
import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

import '../client.dart';

/// Formats backend and network exceptions into clear user-facing messages.
String formatErrorMessage(Object error) {
  if (error is AppException) {
    return error.message;
  }
  if (error is ServerpodClientException) {
    if (error.message.isNotEmpty) {
      return error.message;
    }
    return 'Server request failed. Please try again.';
  }
  final text = error.toString();
  if (text.contains('SocketException') ||
      text.contains('Connection refused') ||
      text.contains('Failed host lookup')) {
    return 'Unable to reach the server. Please check that the Serverpod backend is running.';
  }
  return text.replaceFirst('Exception: ', '');
}

/// Manages authentication state and current [UserProfile] across the app.
class AppSessionController extends ChangeNotifier {
  AppSessionController();

  bool _initialized = false;
  bool _busy = false;
  UserProfile? _currentUser;
  String? _initError;

  bool get isInitialized => _initialized;
  bool get isBusy => _busy;
  bool get isAuthenticated => client.auth.isAuthenticated && _currentUser != null;
  UserProfile? get currentUser => _currentUser;
  bool get isOrganizer => _currentUser?.role == UserRole.organizer;
  String? get initError => _initError;

  /// Restores any persisted Serverpod JWT session and loads the user profile.
  Future<void> initialize() async {
    _busy = true;
    _initError = null;
    notifyListeners();
    try {
      await client.auth.restore();
      if (client.auth.isAuthenticated) {
        final valid = await client.auth.validateAuthentication(
          timeout: const Duration(seconds: 4),
        );
        if (valid && client.auth.isAuthenticated) {
          _currentUser = await client.authApp.getMyProfile();
        } else {
          _currentUser = null;
        }
      } else {
        _currentUser = null;
      }
      _initialized = true;
    } catch (e) {
      // Keep initialized true if session was simply unauthenticated or timed out
      if (!client.auth.isAuthenticated) {
        _currentUser = null;
        _initialized = true;
      } else {
        _initError = formatErrorMessage(e);
      }
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    _busy = true;
    notifyListeners();
    try {
      final authSuccess = await client.authApp.login(
        email: email.trim(),
        password: password,
      );
      await client.auth.updateSignedInUser(authSuccess);
      _currentUser = await client.authApp.getMyProfile();
      _initialized = true;
      _initError = null;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
    String? phone,
    String? organization,
  }) async {
    _busy = true;
    notifyListeners();
    try {
      final authSuccess = await client.authApp.register(
        fullName: fullName.trim(),
        email: email.trim(),
        password: password,
        role: role,
        phone: phone,
        organization: organization,
      );
      await client.auth.updateSignedInUser(authSuccess);
      _currentUser = await client.authApp.getMyProfile();
      _initialized = true;
      _initError = null;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> refreshProfile() async {
    if (!client.auth.isAuthenticated) return;
    _currentUser = await client.authApp.getMyProfile();
    notifyListeners();
  }

  Future<UserProfile> updateProfile({
    required String fullName,
    String? phone,
    String? organization,
    String? bio,
  }) async {
    final updated = await client.authApp.updateMyProfile(
      fullName: fullName,
      phone: phone,
      organization: organization,
      bio: bio,
    );
    _currentUser = updated;
    notifyListeners();
    return updated;
  }

  Future<void> logout({bool allDevices = false}) async {
    _busy = true;
    notifyListeners();
    try {
      if (allDevices) {
        try {
          await client.authApp.signOutAllSessions();
        } catch (_) {}
        await client.auth.signOutAllDevices();
      } else {
        await client.auth.signOutDevice();
      }
      _currentUser = null;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }
}
