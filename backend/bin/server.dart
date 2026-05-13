import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_cors_headers/shelf_cors_headers.dart';

import '../services/mongo_service.dart';
import '../routes/chat_routes.dart';

void main() async {
  await MongoService.connect();

  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(corsHeaders())
      .addHandler(ChatRoutes().router);

  final server = await io.serve(handler, '0.0.0.0', 3000);

  print('Server running on port ${server.port}');
}
