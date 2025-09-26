import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/db_service.dart';
import '../widgets/todo_item.dart';
import 'add_edit_todo_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> categories = ["All", "Work", "Personal", "Urgent"];
  List<Todo> todos = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
    _loadTodos();
  }

  void _loadTodos() => setState(() => todos = DBService.instance.getTodos());

  List<Todo> _getTodosByCategory(String category) =>
      DBService.instance.getTodosByCategory(category);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: const Text("Professional ToDo App"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelPadding: const EdgeInsets.symmetric(horizontal: 16),
              indicatorColor: Colors.white,
              tabs: categories.map((c) => Tab(text: c)).toList(),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: categories.map((category) {
          final catTodos = _getTodosByCategory(category);
          if (catTodos.isEmpty)
            return const Center(
              child: Text(
                "No ToDos yet!",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: catTodos.length,
            itemBuilder: (_, i) {
              final todo = catTodos[i];
              return TodoItem(
                todo: todo,
                onToggleDone: () => setState(() {
                  todo.isDone = !todo.isDone;
                  DBService.instance.updateTodo(todo);
                }),
                onDelete: () => setState(() {
                  DBService.instance.deleteTodo(todo);
                  _loadTodos();
                }),
                onEdit: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddEditTodoScreen(todo: todo),
                  ),
                ).then((_) => _loadTodos()),
              );
            },
          );
        }).toList(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditTodoScreen()),
        ).then((_) => _loadTodos()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
