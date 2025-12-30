import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../services/api_service.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  List<Todo> todos = [];
  final TextEditingController controller = TextEditingController();

  Future<void> loadTodos() async {
    todos = await ApiService.fetchTodos();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo App")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration:
                        const InputDecoration(hintText: "Enter todo"),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () async {
                    if (controller.text.isNotEmpty) {
                      await ApiService.addTodo(controller.text);
                      controller.clear();
                      loadTodos();
                    }
                  },
                )
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Checkbox(
                    value: todos[index].completed,
                    onChanged: (value) async {
                      await ApiService.updateTodo(
                          todos[index].id, value!);
                      loadTodos();
                    },
                  ),
                  title: Text(
                    todos[index].title,
                    style: TextStyle(
                      decoration: todos[index].completed
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      await ApiService.deleteTodo(todos[index].id);
                      loadTodos();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
