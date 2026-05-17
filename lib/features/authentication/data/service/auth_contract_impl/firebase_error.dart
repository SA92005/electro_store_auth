class FirebaseErrorMapper {
  static String mapError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'لا يوجد حساب بهذا البريد الإلكتروني';

      case 'wrong-password':
        return 'كلمة المرور غير صحيحة';

      case 'email-already-in-use':
        return 'هذا البريد الإلكتروني مستخدم بالفعل';

      case 'weak-password':
        return 'كلمة المرور ضعيفة جداً';

      case 'invalid-email':
        return 'البريد الإلكتروني غير صحيح';

      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}
