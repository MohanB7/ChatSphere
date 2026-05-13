import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  late IO.Socket socket;

  void connect(String roomId, Function(dynamic) onMessageReceived, Function(dynamic) onMessagesSeen) {
    socket = IO.io('http://localhost:5000', IO.OptionBuilder()
      .setTransports(['websocket'])
      .disableAutoConnect()
      .build());

    socket.connect();

    socket.onConnect((_) {
      print('Connected to Socket.io');
      socket.emit('join_room', roomId);
    });

    socket.on('receive_message', (data) {
      onMessageReceived(data);
    });

    socket.on('messages_seen', (data) {
      onMessagesSeen(data);
    });

    socket.onDisconnect((_) => print('Disconnected from Socket.io'));
  }

  void sendMessage(String roomId, String senderId, String message) {
    socket.emit('send_message', {
      'roomId': roomId,
      'senderId': senderId,
      'message': message,
    });
  }

  void markSeen(String roomId, String userId) {
    socket.emit('mark_seen', {
      'roomId': roomId,
      'userId': userId,
    });
  }

  void dispose() {
    socket.disconnect();
    socket.dispose();
  }
}
