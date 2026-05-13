class Message {
  final String id;
  final String roomId;
  final String senderId;
  final String message;
  final DateTime timestamp;
  final bool isSeen;

  Message({
    required this.id,
    required this.roomId,
    required this.senderId,
    required this.message,
    required this.timestamp,
    this.isSeen = false,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['_id'],
      roomId: json['roomId'],
      senderId: json['senderId'],
      message: json['message'],
      timestamp: DateTime.parse(json['timestamp']),
      isSeen: json['isSeen'] ?? false,
    );
  }
}
