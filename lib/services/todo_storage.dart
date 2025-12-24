import 'package:hive/hive.dart';
import '../models/todo_model.dart';

class TodoStorage {
  final Box<TodoModel> _box = Hive.box<TodoModel>('todos');

  List<TodoModel> getTodos({bool secretOnly = false}) {
    return _box.values
        .where((t) => secretOnly ? t.secret : !t.secret)
        .toList();
  }

  Future<void> add(TodoModel todo) async {
    await _box.add(todo);
  }

  Future<void> toggle(TodoModel todo) async {
    todo.done = !todo.done;
    await todo.save();
  }

  Future<void> delete(TodoModel todo) async {
    await todo.delete();
  }
}
