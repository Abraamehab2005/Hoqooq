enum AuthError {
  invalidCredentials,
  network,
  tooManyRequests,
  emailAlreadyInUse,
  weakPassword,
  unknown,
}

class AuthException implements Exception {
  const AuthException(this.error);
  final AuthError error;
}
