// Dummy Apple Sign-In placeholder for Android-only builds.

class AuthorizationCredentialAppleID {
  final String userIdentifier;
  final String email;
  final String givenName;
  final String familyName;
  final String identityToken;
  final String authorizationCode;

  AuthorizationCredentialAppleID({
    required this.userIdentifier,
    required this.email,
    required this.givenName,
    required this.familyName,
    required this.identityToken,
    required this.authorizationCode,
  });
}

class SignInWithApple {
  static Future<AuthorizationCredentialAppleID> getAppleIDCredential({
    required List scopes,
    String? nonce,
    String? state,
  }) async {
    throw UnsupportedError('Apple Sign-In is not supported on this platform.');
  }
}

class AppleIDAuthorizationScopes {
  static const email = 'email';
  static const fullName = 'fullName';
}
