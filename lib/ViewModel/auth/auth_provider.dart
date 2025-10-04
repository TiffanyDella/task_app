import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:task_app/Model/auth/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  AuthProvider() {
    _authService.authStateChanges.listen((user) {
      notifyListeners();
    });
  }

  User? get currentUser => _authService.currentUser;
  bool get isLoggedIn => currentUser != null;

  Future<bool> signUp(String email, String password, String name) async {
    final user = await _authService.signUpWithEmail(email, password, name);
    notifyListeners();
    return user != null;
  }

  Future<bool> signIn(String email, String password) async {
    final user = await _authService.signInWithEmail(email, password);
    notifyListeners();
    return user != null;
  }

  Future<void> signOut() async {
    await _authService.signOut();
    notifyListeners();
  }
}