class ChatHistory {
  final String id;
  final String contactId;
  final String contactName;
  final String contactInitial;
  final String lastMessage;
  final String lastMessageTime;
  final int unreadCount;
  final bool isOnline;

  ChatHistory({
    required this.id,
    required this.contactId,
    required this.contactName,
    required this.contactInitial,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.isOnline = false,
  });
}

