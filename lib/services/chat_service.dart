import '../models/chat_message.dart';
import '../models/chat_history.dart';
import 'api_service.dart';
import 'user_service.dart';
import 'package:intl/intl.dart';

class ChatService {
  static final ChatService _instance = ChatService._internal();
  factory ChatService() => _instance;
  ChatService._internal();

  final Map<String, List<ChatMessage>> _chatMessages = {};
  final Map<String, ChatHistory> _chatHistory = {};
  final ApiService _apiService = ApiService();

  List<ChatMessage> getMessages(String userId) {
    return _chatMessages[userId] ?? [];
  }

  Future<void> sendMessage(String userId, String content, String senderInitial) async {
    if (content.trim().isEmpty) return;

    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: 'me',
      senderName: 'You',
      senderInitial: senderInitial,
      content: content.trim(),
      timestamp: DateFormat('h:mm a').format(DateTime.now()),
      isMe: true,
    );

    _chatMessages.putIfAbsent(userId, () => []).add(message);
    _updateChatHistory(userId, content.trim(), true);
  }

  Future<void> fetchAndAddReceiverMessage(String userId, String receiverName, String receiverInitial) async {
    final messageText = await _apiService.fetchRandomMessage();
    
    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: userId,
      senderName: receiverName,
      senderInitial: receiverInitial,
      content: messageText,
      timestamp: DateFormat('h:mm a').format(DateTime.now()),
      isMe: false,
    );

    _chatMessages.putIfAbsent(userId, () => []).add(message);
    _updateChatHistory(userId, messageText, false);
  }

  void _updateChatHistory(String userId, String lastMessage, bool isFromMe) {
    final user = UserService().getUserById(userId);
    if (user == null) return;

    _chatHistory[userId] = ChatHistory(
      id: userId,
      contactId: userId,
      contactName: user.name,
      contactInitial: user.initial,
      lastMessage: lastMessage,
      lastMessageTime: 'Just now',
      unreadCount: isFromMe ? 0 : (_chatHistory[userId]?.unreadCount ?? 0) + 1,
      isOnline: user.isOnline,
    );
  }

  List<ChatHistory> getChatHistory() {
    return _chatHistory.values.toList()
      ..sort((a, b) {
        return b.id.compareTo(a.id);
      });
  }

  ChatHistory? getChatHistoryForUser(String userId) {
    return _chatHistory[userId];
  }

  void markAsRead(String userId) {
    final history = _chatHistory[userId];
    if (history != null) {
      _chatHistory[userId] = ChatHistory(
        id: history.id,
        contactId: history.contactId,
        contactName: history.contactName,
        contactInitial: history.contactInitial,
        lastMessage: history.lastMessage,
        lastMessageTime: history.lastMessageTime,
        unreadCount: 0,
        isOnline: history.isOnline,
      );
    }
  }
}

