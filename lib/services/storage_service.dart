import 'package:hive/hive.dart';
import '../models/todo_model.dart';

class StorageService {
  final Box box = Hive.box('todos');

  List<TodoModel> getTodos({bool secretOnly = false}) {
    final list = box.values
        .map((e) => TodoModel.fromMap(Map.from(e)))
        .where((t) => secretOnly ? t.secret : !t.secret)
        .toList();
    return list;
  }

  void addTodo(TodoModel todo) {
    box.put(todo.id, todo.toMap());
  }

  void deleteTodo(String id) {
    box.delete(id);
  }

  void toggleDone(String id) {
    final map = Map.from(box.get(id));
    map['done'] = !map['done'];
    box.put(id, map);
  }
}
