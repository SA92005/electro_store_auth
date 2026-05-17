import 'package:electronic_store/features/authentication/data/service/auth_contract/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MockAuthService implements BaseAuthService {
  @override
  Future<void> login({required String email, required String password}) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email == 'test@error.com') {
      throw FirebaseAuthException(code: 'user-not-found');
    }

    if (password != 'Sa@1234') {
      throw FirebaseAuthException(code: 'wrong-password');
    }
  }

  @override
  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email == 'test@error.com') {
      throw FirebaseAuthException(code: 'email-already-in-use');
    }

    if (password.length < 6) {
      throw FirebaseAuthException(code: 'weak-password');
    }
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
