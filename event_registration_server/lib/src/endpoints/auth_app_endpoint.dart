import 'package:email_validator/email_validator.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../helpers/session_helpers.dart';

/// Authentication and user profile management endpoint.
class AuthAppEndpoint extends Endpoint {
  /// Registers a new user (Participant or Event Organizer) with Argon2id
  /// password hashing and returns an authenticated JWT session.
  Future<AuthSuccess> register(
    Session session, {
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
    String? phone,
    String? organization,
  }) async {
    final trimmedName = fullName.trim();
    final normalizedEmail = email.trim().toLowerCase();
    final trimmedPhone = phone?.trim();
    final trimmedOrg = organization?.trim();

    if (trimmedName.length < 2) {
      failWith('validation_error', 'Full name must be at least 2 characters.');
    }
    if (!EmailValidator.validate(normalizedEmail)) {
      failWith('validation_error', 'Please enter a valid email address.');
    }
    if (password.length < 8) {
      failWith(
        'validation_error',
        'Password must be at least 8 characters long.',
      );
    }

    final existingProfile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalizedEmail),
    );
    final existingAccount = await AuthServices.instance.emailIdp.admin
        .findAccount(session, email: normalizedEmail);
    if (existingProfile != null || existingAccount != null) {
      failWith(
        'email_exists',
        'An account with this email address already exists.',
      );
    }

    return session.db.transaction((tx) async {
      final authUser = await AuthServices.instance.authUsers.create(
        session,
        scopes: {Scope(role.name)},
        transaction: tx,
      );

      await AuthServices.instance.emailIdp.admin.createEmailAuthentication(
        session,
        authUserId: authUser.id,
        email: normalizedEmail,
        password: password,
        transaction: tx,
      );

      await AuthServices.instance.userProfiles.createUserProfile(
        session,
        authUser.id,
        UserProfileData(
          userName: trimmedName,
          fullName: trimmedName,
          email: normalizedEmail,
        ),
        transaction: tx,
      );

      final now = DateTime.now().toUtc();
      await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserId: authUser.id,
          fullName: trimmedName,
          email: normalizedEmail,
          role: role,
          phone: (trimmedPhone?.isNotEmpty ?? false) ? trimmedPhone : null,
          organization: (trimmedOrg?.isNotEmpty ?? false) ? trimmedOrg : null,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      return AuthServices.instance.tokenManager.issueToken(
        session,
        authUserId: authUser.id,
        method: 'email',
        scopes: authUser.scopes,
        transaction: tx,
      );
    });
  }

  /// Authenticates an existing user by email and password and returns a JWT session.
  Future<AuthSuccess> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (!EmailValidator.validate(normalizedEmail) || password.isEmpty) {
      failWith('invalid_credentials', 'Invalid email or password.');
    }

    try {
      final authSuccess = await AuthServices.instance.emailIdp.login(
        session,
        email: normalizedEmail,
        password: password,
      );

      final existingProfile = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authSuccess.authUserId),
      );
      if (existingProfile == null) {
        final now = DateTime.now().toUtc();
        await UserProfile.db.insertRow(
          session,
          UserProfile(
            authUserId: authSuccess.authUserId,
            fullName: normalizedEmail.split('@').first,
            email: normalizedEmail,
            role: UserRole.participant,
            createdAt: now,
            updatedAt: now,
          ),
        );
      }

      return authSuccess;
    } on EmailAccountLoginException catch (e) {
      if (e.reason == EmailAccountLoginExceptionReason.tooManyAttempts) {
        failWith(
          'too_many_attempts',
          'Too many failed login attempts. Please wait and try again.',
        );
      }
      failWith('invalid_credentials', 'Invalid email or password.');
    } on AuthUserBlockedException {
      failWith('account_blocked', 'This account has been suspended.');
    }
  }

  /// Returns the currently authenticated user's profile.
  Future<UserProfile> getMyProfile(Session session) async {
    return requireAuthenticatedUserProfile(session);
  }

  /// Updates the currently authenticated user's profile fields.
  Future<UserProfile> updateMyProfile(
    Session session, {
    required String fullName,
    String? phone,
    String? organization,
    String? bio,
  }) async {
    final profile = await requireAuthenticatedUserProfile(session);
    final trimmedName = fullName.trim();
    if (trimmedName.length < 2) {
      failWith('validation_error', 'Full name must be at least 2 characters.');
    }

    final updated = profile.copyWith(
      fullName: trimmedName,
      phone: (phone?.trim().isNotEmpty ?? false) ? phone!.trim() : null,
      organization: (organization?.trim().isNotEmpty ?? false)
          ? organization!.trim()
          : null,
      bio: (bio?.trim().isNotEmpty ?? false) ? bio!.trim() : null,
      updatedAt: DateTime.now().toUtc(),
    );

    return UserProfile.db.updateRow(session, updated);
  }

  /// Revokes all active sessions for the current user across devices.
  Future<void> signOutAllSessions(Session session) async {
    final authUserId = requireAuthUserId(session);
    await AuthServices.instance.tokenManager.revokeAllTokens(
      session,
      authUserId: authUserId,
    );
  }
}
