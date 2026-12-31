import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

/// Configures Serverpod authentication services (JWT token manager and
/// Argon2id-backed email identity provider).
void configureAuthServices(Serverpod pod) {
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      ServerpodCloudEmailIdpConfig(
        appDisplayName: 'EventHub',
      ),
    ],
  );
}

/// Ensures [AuthServices] is initialized when running inside `serverpod_test`,
/// which boots a [TestServerpod] without calling `lib/server.dart`.
void ensureAuthServicesInitializedForTest() {
  try {
    AuthServices.instance;
  } catch (_) {
    final pepper =
        Serverpod.instance.getPassword('emailSecretHashPepper') ??
        'test_email_secret_hash_pepper_32chars';
    final jwtKey =
        Serverpod.instance.getPassword('jwtHmacSha512PrivateKey') ??
        'test_jwt_hmac_sha512_private_key_32chars';
    final refreshPepper =
        Serverpod.instance.getPassword('jwtRefreshTokenHashPepper') ??
        'test_jwt_refresh_token_hash_pepper_32chars';

    AuthServices.set(
      tokenManagerBuilders: [
        JwtConfig(
          algorithm: JwtAlgorithm.hmacSha512(SecretKey(jwtKey)),
          refreshTokenHashPepper: refreshPepper,
        ),
      ],
      identityProviderBuilders: [
        EmailIdpConfig(
          secretHashPepper: pepper,
          sendRegistrationVerificationCode: (
            session, {
            required email,
            required accountRequestId,
            required verificationCode,
            required transaction,
          }) {},
          sendPasswordResetVerificationCode: (
            session, {
            required email,
            required passwordResetRequestId,
            required verificationCode,
            required transaction,
          }) {},
        ),
      ],
    );
  }
}
