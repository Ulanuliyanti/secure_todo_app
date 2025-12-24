import 'package:hive/hive.dart';
import '../models/todo_model.dart';

class LocalStorageService {
  static const boxName = 'todo_box';

  Future<Box<TodoModel>> _box() async {
    return await Hive.openBox<TodoModel>(boxName);
  }

  Future<List<TodoModel>> getAll() async {
    final box = await _box();
    return box.values.toList();
  }

  Future<void> add(TodoModel todo) async {
    final box = await _box();
    await box.put(todo.id, todo);
  }

  Future<void> delete(String id) async {
    final box = await _box();
    await box.delete(id);
  }
}
