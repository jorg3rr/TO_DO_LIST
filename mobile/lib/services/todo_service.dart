import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo_model.dart';

class TodoService {

  static const String baseUrl =
      'http://localhost:8000/api/todo/';

  // ================= GET =================
  static Future<List<TodoList>>
      getTodoLists() async {

    final response =
        await http.get(
      Uri.parse(baseUrl),
    );

    if (response.statusCode == 200) {

      final List data =
          json.decode(response.body);

      return data
          .map(
            (json) =>
                TodoList.fromJson(json),
          )
          .toList();
    }

    throw Exception(
      'Error al cargar listas',
    );
  }
  
  // ================= DELETE =================
  static Future<void>
      deleteTodoList(
    int id,
  ) async {

    final response =
        await http.delete(
      Uri.parse(
        '$baseUrl$id/',
      ),
    );

    if (response.statusCode != 204) {

      throw Exception(
        'Error al eliminar',
      );
    }
  }
  // ================= CREATE =================
  static Future<void> createTodoList(
    TodoList todoList,
  ) async {

    final response = await http.post(

      Uri.parse(baseUrl),

      headers: {
        'Content-Type': 'application/json',
      },

      body: jsonEncode(
        todoList.toJson(),
      ),
    );

    if (response.statusCode != 201) {

      throw Exception(
        'Error al crear lista',
      );
    }
  }

  // ================= UPDATE =================
  static Future<void> updateTodoList(
    int id,
    TodoList todoList,
  ) async {

    final response = await http.put(

      Uri.parse('$baseUrl$id/'),

      headers: {
        'Content-Type': 'application/json',
      },

      body: jsonEncode(
        todoList.toJson(),
      ),
    );

    if (response.statusCode != 200) {

      throw Exception(
        'Error al actualizar lista',
      );
    }
  }

}