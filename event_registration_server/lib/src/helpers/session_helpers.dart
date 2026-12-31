import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../generated/protocol.dart';

const List<String> kDefaultEventCategories = [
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

final Random _secureRandom = Random.secure();
const String _codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

/// Throws an [AppException] with the given [code] and [message].
Never failWith(String code, String message) {
  throw AppException(code: code, message: message);
}

/// Returns the authenticated [UuidValue] or throws an unauthorized [AppException].
UuidValue requireAuthUserId(Session session) {
  final authInfo = session.authenticated;
  if (authInfo == null) {
    failWith('unauthorized', 'Please sign in to continue.');
  }
  return authInfo.authUserId;
}

/// Returns the [UserProfile] for the currently authenticated user.
Future<UserProfile> requireAuthenticatedUserProfile(
  Session session, {
  Transaction? transaction,
}) async {
  final authUserId = requireAuthUserId(session);
  final profile = await UserProfile.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
    transaction: transaction,
  );
  if (profile == null) {
    failWith('profile_not_found', 'User profile could not be found.');
  }
  return profile;
}

/// Returns the [UserProfile] for the currently authenticated organizer.
Future<UserProfile> requireOrganizerProfile(
  Session session, {
  Transaction? transaction,
}) async {
  final profile = await requireAuthenticatedUserProfile(
    session,
    transaction: transaction,
  );
  if (profile.role != UserRole.organizer) {
    failWith(
      'forbidden',
      'Only event organizers are permitted to perform this action.',
    );
  }
  return profile;
}

/// Generates a collision-resistant human-readable code such as `REG-AB12-CD34`.
String generateUniqueCode(String prefix, {int groups = 2, int groupLen = 4}) {
  final buffer = StringBuffer(prefix);
  for (var g = 0; g < groups; g++) {
    buffer.write('-');
    for (var i = 0; i < groupLen; i++) {
      buffer.write(_codeAlphabet[_secureRandom.nextInt(_codeAlphabet.length)]);
    }
  }
  return buffer.toString();
}

String _qrSigningSecret(Session session) {
  return session.passwords['jwtHmacSha512PrivateKey'] ??
      'event_registration_qr_fallback_secret';
}

/// Creates a tamper-evident QR payload for a ticket.
String buildSignedQrPayload(
  Session session, {
  required String ticketCode,
  required int eventId,
}) {
  final message = '$ticketCode:$eventId';
  final hmac = Hmac(sha256, utf8.encode(_qrSigningSecret(session)));
  final digest = hmac.convert(utf8.encode(message)).toString().substring(0, 16);
  return 'EVREG:v1:$ticketCode:$eventId:$digest';
}

/// Parses either a raw ticket code or a signed QR payload `EVREG:v1:...`.
({String ticketCode, int? eventId, bool signatureValid}) parseTicketInput(
  Session session,
  String rawInput,
) {
  final trimmed = rawInput.trim();
  if (trimmed.isEmpty) {
    failWith('validation_error', 'Please enter a ticket code or scan a QR code.');
  }

  if (!trimmed.startsWith('EVREG:')) {
    return (
      ticketCode: trimmed.toUpperCase(),
      eventId: null,
      signatureValid: true,
    );
  }

  final parts = trimmed.split(':');
  if (parts.length != 5 || parts[1] != 'v1') {
    return (
      ticketCode: '',
      eventId: null,
      signatureValid: false,
    );
  }

  final ticketCode = parts[2].trim().toUpperCase();
  final eventId = int.tryParse(parts[3]);
  final providedSig = parts[4];
  if (ticketCode.isEmpty || eventId == null) {
    return (
      ticketCode: '',
      eventId: null,
      signatureValid: false,
    );
  }

  final expected = buildSignedQrPayload(
    session,
    ticketCode: ticketCode,
    eventId: eventId,
  );
  final expectedSig = expected.split(':').last;
  return (
    ticketCode: ticketCode,
    eventId: eventId,
    signatureValid: providedSig == expectedSig,
  );
}
