class ChatItem {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String avatar;
  final bool isOnline;

  ChatItem({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.avatar,
    this.isOnline = false,
  });

  factory ChatItem.fromJson(Map<String, dynamic> json) {
    return ChatItem(
      id: json['id'],
      name: json['name'],
      lastMessage: json['lastMessage'],
      time: json['time'],
      unreadCount: json['unreadCount'],
      avatar: json['avatar'],
      isOnline: json['isOnline'] ?? false,
    );
  }
}
