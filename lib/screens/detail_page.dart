import 'package:flutter/material.dart';
import '../models/todo_model.dart';

class DetailPage extends StatelessWidget {
  final TodoModel todo;
  const DetailPage({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(todo.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(todo.content),
      ),
    );
  }
}
