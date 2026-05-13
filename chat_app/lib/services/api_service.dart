import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:5000/api'; // Use localhost for Web/Desktop

  static Future<Map<String, dynamic>> createRoom(String username) async {
    final response = await http.post(
      Uri.parse('$baseUrl/createRoom'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username}),
    );
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> joinRoom(String roomId, String username) async {
    final response = await http.post(
      Uri.parse('$baseUrl/joinRoom'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'roomId': roomId, 'username': username}),
    );
    return jsonDecode(response.body);
  }

  static Future<List<dynamic>> getMessages(String roomId) async {
    final response = await http.get(Uri.parse('$baseUrl/messages/$roomId'));
    return jsonDecode(response.body);
  }
}
