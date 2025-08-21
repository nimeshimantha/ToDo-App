import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'theme.dart';
import 'pages/splash_page.dart';
import 'pages/auth_page.dart';
import 'pages/home_shell.dart';
import 'pages/add_todo_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: appTheme(),
      debugShowCheckedModeBanner: false,

      // Initial page
      home: const SplashPage(),

      // Named routes for navigation
      routes: {
        '/auth': (_) => const AuthPage(),
        '/home': (_) => const HomeShell(),
        '/add-todo': (_) => const AddTodoPage(),
      },
    );
  }
}
