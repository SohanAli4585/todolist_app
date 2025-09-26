import 'package:hive/hive.dart';
import '../models/todo.dart';

class DBService {
  static const String _boxName = 'todosBox';
  static DBService instance = DBService();

  late Box<Todo> _box;

  Future<void> init() async {
    _box = await Hive.openBox<Todo>(_boxName);
  }

  List<Todo> getTodos() => _box.values.toList().reversed.toList();

  Future<void> addTodo(Todo todo) async => await _box.add(todo);

  Future<void> updateTodo(Todo todo) async => await todo.save();

  Future<void> deleteTodo(Todo todo) async => await todo.delete();

  List<Todo> getTodosByCategory(String category) {
    if (category == "All") return getTodos();
    return _box.values.where((t) => t.category == category).toList();
  }
}
