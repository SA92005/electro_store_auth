import 'package:electronic_store/features/authentication/data/service/auth_contract/auth_service.dart';
import 'package:electronic_store/features/authentication/data/service/auth_contract_impl/firebase_error.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final BaseAuthService authService;

  AuthCubit(this.authService) : super(AuthInitial());

  bool isPasswordHidden = true;

  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    emit(PasswordVisibilityChanged());
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());

    try {
      await authService.login(email: email, password: password);
      emit(AuthSuccess());
    } catch (e) {
      String message = 'حدث خطأ غير متوقع';

      if (e is FirebaseAuthException) {
        message = FirebaseErrorMapper.mapError(e.code);
      }

      emit(AuthError(message));
    }
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());

    try {
      await authService.register(
        fullName: fullName,
        email: email,
        password: password,
      );

      emit(AuthSuccess());
    } catch (e) {
      String message = 'حدث خطأ غير متوقع';

      if (e is FirebaseAuthException) {
        message = FirebaseErrorMapper.mapError(e.code);
      }

      emit(AuthError(message));
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());

    try {
      await authService.logout();
      emit(AuthLoggedOut());
    } catch (e) {
      String message = 'حدث خطأ غير متوقع';

      if (e is FirebaseAuthException) {
        message = FirebaseErrorMapper.mapError(e.code);
      }

      emit(AuthError(message));
    }
  }
}
