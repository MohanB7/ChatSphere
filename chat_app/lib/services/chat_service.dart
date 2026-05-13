import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/message.dart';

class ChatService {
  String baseUrl = "http://10.0.2.2:3000";

  Future sendMessage(String sender, String receiver, String message) async {
    await http.post(
      Uri.parse("$baseUrl/sendMessage"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(
          {"sender": sender, "receiver": receiver, "message": message}),
    );
  }

  Future<List<Message>> getMessages() async {
    final response = await http.get(Uri.parse("$baseUrl/messages"));

    List data = jsonDecode(response.body);

    return data.map((e) => Message.fromJson(e)).toList();
  }
}
