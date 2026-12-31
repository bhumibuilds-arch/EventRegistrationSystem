/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:event_registration_client/src/protocol/banner_upload_result.dart'
    as _ixwn9syg;
import 'package:event_registration_client/src/protocol/event.dart' as _il2zyr5o;
import 'package:event_registration_client/src/protocol/event_details_view.dart'
    as _i364mq64;
import 'package:event_registration_client/src/protocol/event_status.dart'
    as _isi2m1bw;
import 'package:event_registration_client/src/protocol/event_type.dart'
    as _i1ymcbid;
import 'package:event_registration_client/src/protocol/greetings/greeting.dart'
    as _ijbboi4r;
import 'package:event_registration_client/src/protocol/organizer_dashboard_stats.dart'
    as _iyz4uoev;
import 'package:event_registration_client/src/protocol/participant_record.dart'
    as _iazeoti1;
import 'package:event_registration_client/src/protocol/registration_status.dart'
    as _iu36qui0;
import 'package:event_registration_client/src/protocol/registration_with_ticket.dart'
    as _ix7qdgld;
import 'package:event_registration_client/src/protocol/ticket_verification_result.dart'
    as _iyrn4j9m;
import 'package:event_registration_client/src/protocol/user_profile.dart'
    as _ien7vbpv;
import 'package:event_registration_client/src/protocol/user_role.dart'
    as _ittaonpm;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Authentication and user profile management endpoint.
/// {@category Endpoint}
class EndpointAuthApp extends _isc.EndpointRef {
  EndpointAuthApp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'authApp';

  /// Registers a new user (Participant or Event Organizer) with Argon2id
  /// password hashing and returns an authenticated JWT session.
  _ida.Future<_iacc.AuthSuccess> register({
    required String fullName,
    required String email,
    required String password,
    required _ittaonpm.UserRole role,
    String? phone,
    String? organization,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'authApp',
    'register',
    {
      'fullName': fullName,
      'email': email,
      'password': password,
      'role': role,
      'phone': phone,
      'organization': organization,
    },
  );

  /// Authenticates an existing user by email and password and returns a JWT session.
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'authApp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Returns the currently authenticated user's profile.
  _ida.Future<_ien7vbpv.UserProfile> getMyProfile() =>
      caller.callServerEndpoint<_ien7vbpv.UserProfile>(
        'authApp',
        'getMyProfile',
        {},
      );

  /// Updates the currently authenticated user's profile fields.
  _ida.Future<_ien7vbpv.UserProfile> updateMyProfile({
    required String fullName,
    String? phone,
    String? organization,
    String? bio,
  }) => caller.callServerEndpoint<_ien7vbpv.UserProfile>(
    'authApp',
    'updateMyProfile',
    {
      'fullName': fullName,
      'phone': phone,
      'organization': organization,
      'bio': bio,
    },
  );

  /// Revokes all active sessions for the current user across devices.
  _ida.Future<void> signOutAllSessions() => caller.callServerEndpoint<void>(
    'authApp',
    'signOutAllSessions',
    {},
  );
}

/// Endpoint for event discovery, banner uploads, and organizer event management.
/// {@category Endpoint}
class EndpointEvent extends _isc.EndpointRef {
  EndpointEvent(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'event';

  /// Returns supported event categories.
  _ida.Future<List<String>> getCategories() =>
      caller.callServerEndpoint<List<String>>(
        'event',
        'getCategories',
        {},
      );

  /// Browses published events with optional search, category, type, and date filters.
  _ida.Future<List<_i364mq64.EventDetailsView>> listEvents({
    String? searchQuery,
    String? category,
    _i1ymcbid.EventType? eventType,
    DateTime? startAfter,
    DateTime? startBefore,
    required bool upcomingOnly,
    required bool newestFirst,
  }) => caller.callServerEndpoint<List<_i364mq64.EventDetailsView>>(
    'event',
    'listEvents',
    {
      'searchQuery': searchQuery,
      'category': category,
      'eventType': eventType,
      'startAfter': startAfter,
      'startBefore': startBefore,
      'upcomingOnly': upcomingOnly,
      'newestFirst': newestFirst,
    },
  );

  /// Returns details for a single event, including organizer info and caller's
  /// registration/ticket if signed in.
  _ida.Future<_i364mq64.EventDetailsView> getEventDetails({
    required int eventId,
  }) => caller.callServerEndpoint<_i364mq64.EventDetailsView>(
    'event',
    'getEventDetails',
    {'eventId': eventId},
  );

  /// Uploads an event banner image to Serverpod public storage.
  _ida.Future<_ixwn9syg.BannerUploadResult> uploadBanner({
    required String fileName,
    required _idt.ByteData data,
  }) => caller.callServerEndpoint<_ixwn9syg.BannerUploadResult>(
    'event',
    'uploadBanner',
    {
      'fileName': fileName,
      'data': data,
    },
  );

  /// Creates a new event owned by the authenticated organizer.
  _ida.Future<_il2zyr5o.Event> createEvent({
    required String title,
    required String description,
    required String category,
    String? bannerUrl,
    String? bannerStoragePath,
    required String venue,
    required String location,
    String? meetingUrl,
    required _i1ymcbid.EventType eventType,
    required DateTime startTime,
    required DateTime endTime,
    required DateTime registrationDeadline,
    required int capacity,
    required bool publishImmediately,
  }) => caller.callServerEndpoint<_il2zyr5o.Event>(
    'event',
    'createEvent',
    {
      'title': title,
      'description': description,
      'category': category,
      'bannerUrl': bannerUrl,
      'bannerStoragePath': bannerStoragePath,
      'venue': venue,
      'location': location,
      'meetingUrl': meetingUrl,
      'eventType': eventType,
      'startTime': startTime,
      'endTime': endTime,
      'registrationDeadline': registrationDeadline,
      'capacity': capacity,
      'publishImmediately': publishImmediately,
    },
  );

  /// Updates an existing event owned by the authenticated organizer.
  _ida.Future<_il2zyr5o.Event> updateEvent({
    required int eventId,
    required String title,
    required String description,
    required String category,
    String? bannerUrl,
    String? bannerStoragePath,
    required String venue,
    required String location,
    String? meetingUrl,
    required _i1ymcbid.EventType eventType,
    required DateTime startTime,
    required DateTime endTime,
    required DateTime registrationDeadline,
    required int capacity,
  }) => caller.callServerEndpoint<_il2zyr5o.Event>(
    'event',
    'updateEvent',
    {
      'eventId': eventId,
      'title': title,
      'description': description,
      'category': category,
      'bannerUrl': bannerUrl,
      'bannerStoragePath': bannerStoragePath,
      'venue': venue,
      'location': location,
      'meetingUrl': meetingUrl,
      'eventType': eventType,
      'startTime': startTime,
      'endTime': endTime,
      'registrationDeadline': registrationDeadline,
      'capacity': capacity,
    },
  );

  /// Publishes, unpublishes (draft), or cancels an organizer's own event.
  _ida.Future<_il2zyr5o.Event> updateEventStatus({
    required int eventId,
    required _isi2m1bw.EventStatus status,
  }) => caller.callServerEndpoint<_il2zyr5o.Event>(
    'event',
    'updateEventStatus',
    {
      'eventId': eventId,
      'status': status,
    },
  );

  /// Permanently deletes an organizer's own event.
  _ida.Future<void> deleteEvent({required int eventId}) =>
      caller.callServerEndpoint<void>(
        'event',
        'deleteEvent',
        {'eventId': eventId},
      );

  /// Lists all events created by the authenticated organizer.
  _ida.Future<List<_il2zyr5o.Event>> getMyOrganizedEvents() =>
      caller.callServerEndpoint<List<_il2zyr5o.Event>>(
        'event',
        'getMyOrganizedEvents',
        {},
      );
}

/// Endpoint for organizer analytics, participant management, and ticket check-in.
/// {@category Endpoint}
class EndpointOrganizer extends _isc.EndpointRef {
  EndpointOrganizer(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'organizer';

  /// Returns aggregated dashboard statistics and recent registrations across
  /// the authenticated organizer's own events.
  _ida.Future<_iyz4uoev.OrganizerDashboardStats> getDashboardStats() =>
      caller.callServerEndpoint<_iyz4uoev.OrganizerDashboardStats>(
        'organizer',
        'getDashboardStats',
        {},
      );

  /// Lists participants registered for a specific event owned by the organizer.
  _ida.Future<List<_iazeoti1.ParticipantRecord>> getEventParticipants({
    required int eventId,
    _iu36qui0.RegistrationStatus? statusFilter,
    String? searchQuery,
  }) => caller.callServerEndpoint<List<_iazeoti1.ParticipantRecord>>(
    'organizer',
    'getEventParticipants',
    {
      'eventId': eventId,
      'statusFilter': statusFilter,
      'searchQuery': searchQuery,
    },
  );

  /// Allows an organizer to cancel a participant registration for their own event.
  _ida.Future<_iazeoti1.ParticipantRecord> cancelParticipantRegistration({
    required int registrationId,
  }) => caller.callServerEndpoint<_iazeoti1.ParticipantRecord>(
    'organizer',
    'cancelParticipantRegistration',
    {'registrationId': registrationId},
  );

  /// Looks up a ticket by QR payload or ticket ID without mutating check-in state.
  _ida.Future<_iyrn4j9m.TicketVerificationResult> lookupTicket({
    required String codeOrQrPayload,
    int? eventId,
  }) => caller.callServerEndpoint<_iyrn4j9m.TicketVerificationResult>(
    'organizer',
    'lookupTicket',
    {
      'codeOrQrPayload': codeOrQrPayload,
      'eventId': eventId,
    },
  );

  /// Verifies a ticket and records a one-time check-in atomically, preventing
  /// duplicate check-ins even under concurrent requests.
  _ida.Future<_iyrn4j9m.TicketVerificationResult> checkInTicket({
    required String codeOrQrPayload,
    int? eventId,
    required String method,
    String? notes,
  }) => caller.callServerEndpoint<_iyrn4j9m.TicketVerificationResult>(
    'organizer',
    'checkInTicket',
    {
      'codeOrQrPayload': codeOrQrPayload,
      'eventId': eventId,
      'method': method,
      'notes': notes,
    },
  );
}

/// Endpoint for participant event registrations and personal tickets.
/// {@category Endpoint}
class EndpointRegistration extends _isc.EndpointRef {
  EndpointRegistration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'registration';

  /// Registers the authenticated participant for an event atomically,
  /// enforcing capacity, deadline, event status, and duplicate prevention.
  _ida.Future<_ix7qdgld.RegistrationWithTicket> registerForEvent({
    required int eventId,
    String? notes,
  }) => caller.callServerEndpoint<_ix7qdgld.RegistrationWithTicket>(
    'registration',
    'registerForEvent',
    {
      'eventId': eventId,
      'notes': notes,
    },
  );

  /// Cancels the authenticated participant's own registration and invalidates
  /// its active ticket while freeing up the event slot.
  _ida.Future<_ix7qdgld.RegistrationWithTicket> cancelRegistration({
    required int registrationId,
  }) => caller.callServerEndpoint<_ix7qdgld.RegistrationWithTicket>(
    'registration',
    'cancelRegistration',
    {'registrationId': registrationId},
  );

  /// Lists all registrations belonging to the authenticated participant.
  _ida.Future<List<_ix7qdgld.RegistrationWithTicket>> getMyRegistrations() =>
      caller.callServerEndpoint<List<_ix7qdgld.RegistrationWithTicket>>(
        'registration',
        'getMyRegistrations',
        {},
      );

  /// Lists all tickets issued to the authenticated participant.
  _ida.Future<List<_ix7qdgld.RegistrationWithTicket>> getMyTickets() =>
      caller.callServerEndpoint<List<_ix7qdgld.RegistrationWithTicket>>(
        'registration',
        'getMyTickets',
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ijbboi4r.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ijbboi4r.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAuthApp authApp = EndpointAuthApp(this);

  late final EndpointEvent event = EndpointEvent(this);

  late final EndpointOrganizer organizer = EndpointOrganizer(this);

  late final EndpointRegistration registration = EndpointRegistration(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'authApp': authApp,
    'event': event,
    'organizer': organizer,
    'registration': registration,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
