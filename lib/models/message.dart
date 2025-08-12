class Message {
  final String id;
  final String text;
  final bool isMe;
  final String time;
  final String senderId;
  final String receiverId;
  final MessageType type;

  Message({
    required this.id,
    required this.text,
    required this.isMe,
    required this.time,
    required this.senderId,
    required this.receiverId,
    this.type = MessageType.text,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      text: json['text'],
      isMe: json['isMe'],
      time: json['time'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      type: MessageType.values[json['type'] ?? 0],
    );
  }
}

enum MessageType { text, image, audio, video }
