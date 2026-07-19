enum MessageType { text, image }

class Chat {
  const Chat({
    required this.id,
    required this.memberName,
    required this.memberPhoto,
    required this.isOnline,
    required this.lastMessage,
    required this.timestamp,
    required this.unreadCount,
    required this.messages,
  });

  final String id;
  final String memberName;
  final String memberPhoto;
  final bool isOnline;
  final String lastMessage;
  final DateTime timestamp;
  final int unreadCount;
  final List<Message> messages;

  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(
      id: json['id'] as String,
      memberName: json['memberName'] as String,
      memberPhoto: json['memberPhoto'] as String,
      isOnline: json['isOnline'] as bool,
      lastMessage: json['lastMessage'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      unreadCount: json['unreadCount'] as int,
      messages: (json['messages'] as List<dynamic>)
          .map((item) => Message.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class Message {
  const Message({
    required this.id,
    required this.senderName,
    required this.text,
    required this.isMe,
    required this.timestamp,
    required this.type,
    this.image,
  });

  final String id;
  final String senderName;
  final String text;
  final bool isMe;
  final DateTime timestamp;
  final MessageType type;
  final String? image;

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] as String,
      senderName: json['senderName'] as String,
      text: json['text'] as String,
      isMe: json['isMe'] as bool,
      timestamp: DateTime.parse(json['timestamp'] as String),
      type: MessageType.values.byName(json['type'] as String),
      image: json['image'] as String?,
    );
  }
}
