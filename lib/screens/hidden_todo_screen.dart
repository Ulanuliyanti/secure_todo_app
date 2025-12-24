import 'package:flutter/material.dart';
import '../services/biometric_service.dart';
import '../services/todo_storage.dart';

class HiddenTodoScreen extends StatefulWidget {
  const HiddenTodoScreen({super.key});

  @override
  State<HiddenTodoScreen> createState() => _HiddenTodoScreenState();
}

class _HiddenTodoScreenState extends State<HiddenTodoScreen> {
  final _bio = BiometricService();
  final _storage = TodoStorage();
  bool unlocked = false;

  void _unlock() async {
    if (await _bio.authenticate()) {
      setState(() => unlocked = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final todos = _storage.getTodos(secretOnly: true);

    return Scaffold(
      appBar: AppBar(title: const Text('Secret To-Do')),
      body: unlocked
          ? ListView.builder(
              itemCount: todos.length,
              itemBuilder: (_, i) => ListTile(title: Text(todos[i].title)),
            )
          : Center(
              child: ElevatedButton(
                onPressed: _unlock,
                child: const Text('Scan Fingerprint'),
              ),
            ),
    );
  }
}
