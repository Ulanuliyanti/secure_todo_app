import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/todo_screen.dart';
import 'screens/hidden_todo_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Source To-Do App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      initialRoute: '/',
      routes: {
        '/': (_) => const LoginScreen(),
        '/todo': (_) => const TodoScreen(),
        '/hidden': (_) => const HiddenTodoScreen(),
      },
    );
  }
}
