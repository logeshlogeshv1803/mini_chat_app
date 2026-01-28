import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat_app/services/chat_service.dart';
import 'package:mini_chat_app/services/user_service.dart';
import 'package:mini_chat_app/models/chat_message.dart';
import 'package:mini_chat_app/models/chat_history.dart';

void main() {
  group('ChatService Tests', () {
    late ChatService chatService;
    late UserService userService;
    String testUserId = 'test-user-1';

    setUp(() {
      chatService = ChatService();
      userService = UserService();
      // Add a test user
      userService.addUser('Test User');
      final users = userService.getUsers();
      if (users.isNotEmpty) {
        testUserId = users.first.id;
      }
    });

    test('should return empty list for new user', () {
      final messages = chatService.getMessages('new-user-id');
      expect(messages, isEmpty);
    });

    test('should send a message', () async {
      await chatService.sendMessage(testUserId, 'Hello', 'Y');
      final messages = chatService.getMessages(testUserId);
      
      expect(messages, isNotEmpty);
      expect(messages.length, equals(1));
      expect(messages.first.content, equals('Hello'));
      expect(messages.first.isMe, isTrue);
      expect(messages.first.senderInitial, equals('Y'));
    });

    test('should not send empty message', () async {
      final initialCount = chatService.getMessages(testUserId).length;
      await chatService.sendMessage(testUserId, '', 'Y');
      await chatService.sendMessage(testUserId, '   ', 'Y');
      final messages = chatService.getMessages(testUserId);
      
      expect(messages.length, equals(initialCount));
    });

    test('should fetch and add receiver message', () async {
      await chatService.fetchAndAddReceiverMessage(
        testUserId,
        'Test User',
        'T',
      );
      final messages = chatService.getMessages(testUserId);
      
      expect(messages, isNotEmpty);
      expect(messages.first.isMe, isFalse);
      expect(messages.first.senderName, equals('Test User'));
      expect(messages.first.senderInitial, equals('T'));
    });

    test('should update chat history when sending message', () async {
      await chatService.sendMessage(testUserId, 'Test message', 'Y');
      final history = chatService.getChatHistoryForUser(testUserId);
      
      expect(history, isNotNull);
      expect(history?.lastMessage, equals('Test message'));
      expect(history?.unreadCount, equals(0));
    });

    test('should update chat history when receiving message', () async {
      await chatService.fetchAndAddReceiverMessage(
        testUserId,
        'Test User',
        'T',
      );
      final history = chatService.getChatHistoryForUser(testUserId);
      
      expect(history, isNotNull);
      expect(history?.unreadCount, greaterThan(0));
    });

    test('should mark chat as read', () async {
      await chatService.fetchAndAddReceiverMessage(
        testUserId,
        'Test User',
        'T',
      );
      chatService.markAsRead(testUserId);
      final history = chatService.getChatHistoryForUser(testUserId);
      
      expect(history?.unreadCount, equals(0));
    });

    test('should get chat history list', () {
      final historyList = chatService.getChatHistory();
      expect(historyList, isA<List<ChatHistory>>());
    });

    test('should maintain message order', () async {
      final initialCount = chatService.getMessages(testUserId).length;
      await chatService.sendMessage(testUserId, 'First', 'Y');
      await chatService.sendMessage(testUserId, 'Second', 'Y');
      await chatService.sendMessage(testUserId, 'Third', 'Y');
      
      final messages = chatService.getMessages(testUserId);
      expect(messages.length, equals(initialCount + 3));
      // Check the last 3 messages
      expect(messages[messages.length - 3].content, equals('First'));
      expect(messages[messages.length - 2].content, equals('Second'));
      expect(messages[messages.length - 1].content, equals('Third'));
    });
  });
}

