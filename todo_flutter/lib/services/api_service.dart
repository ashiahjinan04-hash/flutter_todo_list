import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {

  // Chrome/Web
  static const String baseUrl =
      "http://127.0.0.1:8000";

  // Android Emulator
  // static const String baseUrl =
  //     "http://10.0.2.2:8000";

  // Get Todos
  static Future<List<dynamic>>
  getTodos() async {

    final response = await http.get(
      Uri.parse('$baseUrl/todos'),
    );

    return jsonDecode(response.body);
  }

  // Add Todo
  static Future addTodo(
      String title,
      String description) async {

    await http.post(

      Uri.parse('$baseUrl/todos'),

      headers: {
        "Content-Type": "application/json"
      },

      body: jsonEncode({

        "title": title,
        "description": description

      }),
    );
  }

  // Delete Todo
  static Future deleteTodo(
      int id) async {

    await http.delete(

      Uri.parse(
        '$baseUrl/todos/$id',
      ),
    );
  }

  // Toggle Complete
  static Future toggleTodo(
      int id) async {

    await http.put(

      Uri.parse(
        '$baseUrl/todos/$id/toggle',
      ),
    );
  }

  // Update Todo
  static Future updateTodo(

      int id,
      String title,
      String description

      ) async {

    await http.put(

      Uri.parse(
        '$baseUrl/todos/$id',
      ),

      headers: {
        "Content-Type": "application/json"
      },

      body: jsonEncode({

        "title": title,
        "description": description
      }),
    );
  }
}