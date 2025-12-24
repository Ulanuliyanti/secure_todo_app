import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../services/todo_storage.dart';
import '../services/connectivity_service.dart';
import '../services/sync_service.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final _storage = TodoStorage();
  final _sync = SyncService();
  final _conn = ConnectivityService();
  final _c = TextEditingController();

  Future<void> _add(bool secret) async {
    await _storage.add(TodoModel(title: _c.text, secret: secret));
    _c.clear();

    if (await _conn.isOnline()) {
      await _sync.sync(_storage.getTodos());
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final todos = _storage.getTodos();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Source To-Do App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.lock),
            onPressed: () => Navigator.pushNamed(context, '/hidden'),
          )
        ],
      ),
      body: Column(children: [
        TextField(controller: _c),
        Row(children: [
          ElevatedButton(onPressed: () => _add(false), child: const Text('Add')),
          ElevatedButton(onPressed: () => _add(true), child: const Text('Secret')),
        ]),
        Expanded(
          child: ListView.builder(
            itemCount: todos.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(
                todos[i].title,
                style: TextStyle(
                  decoration: todos[i].done ? TextDecoration.lineThrough : null,
                ),
              ),
              leading: Checkbox(
                value: todos[i].done,
                onChanged: (_) async {
                  await _storage.toggle(todos[i]);
                  setState(() {});
                },
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () async {
                  await _storage.delete(todos[i]);
                  setState(() {});
                },
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
