class Message {
  String sender;
  String receiver;
  String message;

  Message({
    required this.sender,
    required this.receiver,
    required this.message,
  });

  Map<String, dynamic> toJson() {
    return {
      "sender": sender,
      "receiver": receiver,
      "message": message,
    };
  }

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      sender: json["sender"],
      receiver: json["receiver"],
      message: json["message"],
    );
  }
}
