abstract class BaseAuthService {
  Future<void> login({required String email, required String password});

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> logout();
}
