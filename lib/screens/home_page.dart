import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';
import '../services/biometric_service.dart';
import '../models/todo_model.dart';
import 'detail_page.dart';
import 'add_todo_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final LocalStorageService storage = LocalStorageService();
  final BiometricService biometric = BiometricService();

  List<TodoModel> todos = [];

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    final data = await storage.getAll();
    setState(() {
      todos = data;
    });
  }

  Future<void> _openTodo(TodoModel todo) async {
    if (todo.isSecret) {
      final ok = await biometric.authenticate();
      if (!ok) return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(todo: todo),
      ),
    );

    _loadTodos();
  }

  Future<void> _deleteTodo(TodoModel todo) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Catatan'),
        content: const Text('Apakah Anda yakin ingin menghapus catatan ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await storage.delete(todo.id);
      _loadTodos();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan dihapus')),
      );
    }
  }

  int _gridCount(BoxConstraints constraints) {
    final width = constraints.maxWidth;
    if (width >= 1200) return 4;
    if (width >= 900) return 3;
    if (width >= 600) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Source To-Do App'),
        centerTitle: true,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Catatan'),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTodoPage()),
          );
          _loadTodos();
        },
      ),
      body: todos.isEmpty
          ? const Center(
              child: Text(
                'Belum ada catatan',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _gridCount(constraints),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    final todo = todos[index];

                    return GestureDetector(
                      onTap: () => _openTodo(todo),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    todo.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                if (todo.isSecret)
                                  const Icon(
                                    Icons.lock,
                                    size: 18,
                                    color: Colors.orange,
                                  ),
                              ],
                            ),
                            const Spacer(),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.redAccent,
                                ),
                                onPressed: () => _deleteTodo(todo),
                                tooltip: 'Hapus',
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
