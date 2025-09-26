import 'package:hive/hive.dart';
part 'todo.g.dart';

@HiveType(typeId: 0)
class Todo extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  bool isDone;

  @HiveField(3)
  String category; // Work, Personal, Urgent, Custom

  @HiveField(4)
  DateTime? dueDate;

  @HiveField(5)
  int priority; // 1: Low, 2: Medium, 3: High

  @HiveField(6)
  DateTime createdAt;

  Todo({
    required this.title,
    required this.description,
    this.isDone = false,
    this.category = "Personal",
    this.dueDate,
    this.priority = 2,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
