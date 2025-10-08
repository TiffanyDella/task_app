import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart';

import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Текущий пользователь
  User? get currentUser => _auth.currentUser;

  // Поток состояния аутентификации
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Регистрация с email и паролем
  Future<User?> signUpWithEmail(
    String email, 
    String password, 
    String name
  ) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      User? user = result.user;

//      if (user != null) {
//   try {
//     await _firestore.collection('users').doc(user.uid).set({
//       'email': email,
//       'name': name,
//       'createdAt': FieldValue.serverTimestamp(),
//       'password': password,
//     });
//   } catch (e) {
//     print('Ошибка записи в Firestore: $e');
//   }
// }

      return user;
    } catch (e) {
      print("Ошибка регистрации: $e");
      return null;
    }
  }

  // Вход с email и паролем
  Future<User?> signInWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      printToConsole("Ошибка входа: $e");
      return null;
    }
  }

  // Выход
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Сброс пароля
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}