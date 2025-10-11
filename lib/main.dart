import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:task_app/Model/shareUID/shareUID_service.dart';
import 'package:task_app/View/AuthScreen/auth_wrapper.dart';
import 'package:task_app/ViewModel/notepad/notepad_provider.dart';
import 'ViewModel/auth/auth_provider.dart';

void main() async {
  GetIt.I.registerLazySingleton<GetUID>(() => GetUID());
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => NoteProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: AuthWrapper(),
      ),
    );
  }
}