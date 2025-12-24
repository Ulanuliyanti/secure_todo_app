import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/todo_model.dart';

class SyncService {
  Future<void> sync(TodoModel todo) async {
    await http.post(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': todo.title,
        'content': todo.content,
      }),
    );
  }
}
