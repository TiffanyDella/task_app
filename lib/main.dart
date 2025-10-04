import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'View/AuthScreen/auth_wrapper.dart';
import 'View/AuthScreen/login_screen.dart';
import 'View/AuthScreen/signup_screen.dart';
import 'View/AuthScreen/taskApp.dart';
import 'ViewModel/auth/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: MaterialApp(
        title: 'Online Notebook',
        initialRoute: '/',
        routes: {
          '/': (context) => AuthWrapper(),
          '/signup': (context) => SignUpScreen(),
          '/login': (context) => LoginScreen(),
          '/home': (context) => HomeScreen(),
        },
      ),
    );
  }
}