import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../services/mongo_service.dart';

class ChatRoutes {
  Router get router {
    final router = Router();

    // Send Message
    router.post('/sendMessage', (Request request) async {
      final body = await request.readAsString();
      final data = jsonDecode(body);

      await MongoService.messageCollection.insertOne({
        "sender": data["sender"],
        "receiver": data["receiver"],
        "message": data["message"],
        "time": DateTime.now().toIso8601String()
      });

      return Response.ok(jsonEncode({"status": "Message Sent"}));
    });

    // Get Messages
    router.get('/messages', (Request request) async {
      final messages = await MongoService.messageCollection.find().toList();

      return Response.ok(
        jsonEncode(messages),
        headers: {"Content-Type": "application/json"},
      );
    });

    return router;
  }
}
