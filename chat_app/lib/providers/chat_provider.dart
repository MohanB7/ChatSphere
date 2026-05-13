import 'package:flutter/material.dart';
import '../models/message.dart';
import '../services/api_service.dart';
import '../services/socket_service.dart';

class ChatProvider with ChangeNotifier {
  final SocketService _socketService = SocketService();
  String? roomId;
  String? userId;
  String? username;
  List<Message> messages = [];
  bool isLoading = false;

  void setRoomData(String rId, String uId, String uName) {
    roomId = rId;
    userId = uId;
    username = uName;
    notifyListeners();
  }

  Future<void> fetchMessages() async {
    if (roomId == null) return;
    isLoading = true;
    notifyListeners();
    try {
      final data = await ApiService.getMessages(roomId!);
      messages = data.map((m) => Message.fromJson(m)).toList();
    } catch (e) {
      print('Error fetching messages: $e');
    }
    isLoading = false;
    notifyListeners();
  }

  void connectToSocket() {
    if (roomId == null) return;
    _socketService.connect(roomId!, (data) {
      final newMessage = Message.fromJson(data);
      messages.add(newMessage);
      notifyListeners();
    }, (data) {
      // Handle messages seen event
      for (var i = 0; i < messages.length; i++) {
        if (messages[i].roomId == data['roomId'] && messages[i].senderId != data['userId']) {
          messages[i] = Message(
            id: messages[i].id,
            roomId: messages[i].roomId,
            senderId: messages[i].senderId,
            message: messages[i].message,
            timestamp: messages[i].timestamp,
            isSeen: true,
          );
        }
      }
      notifyListeners();
    });
  }

  void markMessagesAsSeen() {
    if (roomId == null || userId == null) return;
    _socketService.markSeen(roomId!, userId!);
  }

  void sendMessage(String text) {
    if (roomId == null || userId == null) return;
    _socketService.sendMessage(roomId!, userId!, text);
  }

  @override
  void dispose() {
    _socketService.dispose();
    super.dispose();
  }
}
