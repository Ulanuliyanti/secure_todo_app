import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../screens/todo_screen.dart';
import '../screens/hidden_todo_screen.dart';

class Routes {
  static const login = '/';
  static const todo = '/todo';
  static const hidden = '/hidden';
}

final Map<String, WidgetBuilder> appRoutes = {
  Routes.login: (context) => LoginScreen(),
  Routes.todo: (context) => const TodoScreen(),
  Routes.hidden: (context) => HiddenTodoScreen(),
};
