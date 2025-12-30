import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo_model.dart';

class ApiService {
  static const String baseUrl =
      "http://localhost:5000/api/todos";

  // GET todos
  static Future<List<Todo>> fetchTodos() async {
    final response = await http.get(Uri.parse(baseUrl));
    final List data = jsonDecode(response.body);
    return data.map((e) => Todo.fromJson(e)).toList();
  }

  // ADD todo
  static Future<void> addTodo(String title) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"title": title}),
    );
  }

  // UPDATE todo
  static Future<void> updateTodo(String id, bool completed) async {
    await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"completed": completed}),
    );
  }

  // DELETE todo
  static Future<void> deleteTodo(String id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}
