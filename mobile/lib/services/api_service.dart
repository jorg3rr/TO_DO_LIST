import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // =========================================
  // URL BASE DEL BACKEND DJANGO
  // =========================================

  // Chrome/Web
  static const String baseUrl = 'http://localhost:8000/api/';

  // Android Emulator
  // static const String baseUrl = 'http://10.0.2.2:8000/api/';

  // =========================================
  // GET
  // =========================================

  Future<dynamic> get(String endpoint) async {
    final response = await http.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: {'Content-Type': 'application/json'},
    );

    return _processResponse(response);
  }

  // =========================================
  // POST
  // =========================================

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl$endpoint'),

      headers: {'Content-Type': 'application/json'},

      body: jsonEncode(data),
    );

    return _processResponse(response);
  }

  // =========================================
  // PUT
  // =========================================

  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl$endpoint'),

      headers: {'Content-Type': 'application/json'},

      body: jsonEncode(data),
    );

    return _processResponse(response);
  }

  // =========================================
  // DELETE
  // =========================================

  Future<dynamic> delete(String endpoint) async {
    final response = await http.delete(
      Uri.parse('$baseUrl$endpoint'),

      headers: {'Content-Type': 'application/json'},
    );

    return _processResponse(response);
  }

  // =========================================
  // MANEJO DE RESPUESTAS
  // =========================================

  dynamic _processResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return jsonDecode(response.body);

      case 204:
        return true;

      case 400:
        throw Exception('Solicitud incorrecta');

      case 401:
        throw Exception('No autorizado');

      case 404:
        throw Exception('Recurso no encontrado');

      case 500:
        throw Exception('Error interno del servidor');

      default:
        throw Exception('Error inesperado: ${response.statusCode}');
    }
  }
}
