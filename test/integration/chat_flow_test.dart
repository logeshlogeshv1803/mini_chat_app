import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat_app/services/user_service.dart';
import 'package:mini_chat_app/services/chat_service.dart';

void main() {
  group('Chat Flow Integration Tests', () {
    late UserService userService;
    late ChatService chatService;
    String testUserId = '';

    setUp(() {
      userService = UserService();
      chatService = ChatService();
      
      // Create a test user
      userService.addUser('Integration Test User');
      final users = userService.getUsers();
      testUserId = users.firstWhere((u) => u.name == 'Integration Test User').id;
    });

    test('complete chat flow: add user, send message, receive response', () async {
      // Step 1: Verify user exists
      final user = userService.getUserById(testUserId);
      expect(user, isNotNull);
      expect(user?.name, equals('Integration Test User'));

      // Step 2: Send a message
      await chatService.sendMessage(testUserId, 'Test message', 'Y');
      var messages = chatService.getMessages(testUserId);
      expect(messages.length, equals(1));
      expect(messages.first.content, equals('Test message'));
      expect(messages.first.isMe, isTrue);

      // Step 3: Receive API response
      await chatService.fetchAndAddReceiverMessage(
        testUserId,
        user!.name,
        user.initial,
      );
      messages = chatService.getMessages(testUserId);
      expect(messages.length, equals(2));
      expect(messages.last.isMe, isFalse);
      expect(messages.last.content, isNotEmpty);

      // Step 4: Verify chat history is updated
      final history = chatService.getChatHistoryForUser(testUserId);
      expect(history, isNotNull);
      expect(history?.lastMessage, isNotEmpty);
    }, timeout: Timeout(Duration(seconds: 30)));

    test('multiple messages flow', () async {
      // Clear any existing messages first
      final initialMessages = chatService.getMessages(testUserId);
      final initialCount = initialMessages.length;
      
      // Send multiple messages
      await chatService.sendMessage(testUserId, 'Message 1', 'Y');
      await chatService.sendMessage(testUserId, 'Message 2', 'Y');
      await chatService.sendMessage(testUserId, 'Message 3', 'Y');

      final messages = chatService.getMessages(testUserId);
      expect(messages.length, equals(initialCount + 3));
      // Check the last 3 messages
      expect(messages[messages.length - 3].content, equals('Message 1'));
      expect(messages[messages.length - 2].content, equals('Message 2'));
      expect(messages[messages.length - 1].content, equals('Message 3'));
    });

    test('chat history updates correctly', () async {
      await chatService.sendMessage(testUserId, 'First message', 'Y');
      var history = chatService.getChatHistoryForUser(testUserId);
      expect(history?.lastMessage, equals('First message'));

      await chatService.sendMessage(testUserId, 'Second message', 'Y');
      history = chatService.getChatHistoryForUser(testUserId);
      expect(history?.lastMessage, equals('Second message'));
    });

    test('unread count increments on receiver messages', () async {
      final initialHistory = chatService.getChatHistoryForUser(testUserId);
      final initialUnread = initialHistory?.unreadCount ?? 0;

      await chatService.fetchAndAddReceiverMessage(
        testUserId,
        'Test User',
        'T',
      );

      final updatedHistory = chatService.getChatHistoryForUser(testUserId);
      expect(updatedHistory?.unreadCount, greaterThan(initialUnread));
    }, timeout: Timeout(Duration(seconds: 30)));
  });
}

