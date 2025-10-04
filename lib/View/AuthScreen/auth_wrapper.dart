import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/View/AuthScreen/taskApp.dart';

import '../../ViewModel/auth/auth_provider.dart';
import 'login_screen.dart';

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    
    if (authProvider.isLoggedIn) {
      return HomeScreen();
    } else {
      return LoginScreen(); // или WelcomeScreen с выбором Вход/Регистрация
    }
  }
}