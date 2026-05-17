// import 'package:electronic_store/features/authentication/service/auth_contract/auth_service.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// // import 'base_auth_service.dart';

// class FirebaseAuthService implements BaseAuthService {
//   final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

//   @override
//   Future<void> login({required String email, required String password}) async {
//     try {
//       await _firebaseAuth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//     } on FirebaseAuthException {
//       rethrow;
//     }
//   }

//   @override
//   Future<void> register({
//     required String fullName,
//     required String email,
//     required String password,
//   }) async {
//     try {
//       await _firebaseAuth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//     } on FirebaseAuthException {
//       rethrow;
//     }
//   }

//   @override
//   Future<void> logout() async {
//     await _firebaseAuth.signOut();
//   }
// }
