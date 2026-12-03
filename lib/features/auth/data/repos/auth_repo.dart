abstract class AuthRepo {
  // todo : login
  Future<void> signIn({required String email, required String password});

  // todo: register
  Future<void> register({
    required String name,
    required String email,
    required String password,
  });
}
