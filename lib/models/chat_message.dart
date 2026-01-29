class ChatMessage {
  final String id;
  final String senderId;
  final String senderName;
  final String senderInitial;
  final String content;
  final String timestamp;
  final bool isMe;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderInitial,
    required this.content,
    required this.timestamp,
    required this.isMe,
  });
}

