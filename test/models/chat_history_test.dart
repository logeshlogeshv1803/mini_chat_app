import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat_app/models/chat_history.dart';

void main() {
  group('ChatHistory Model Tests', () {
    test('should create chat history with all properties', () {
      final history = ChatHistory(
        id: '1',
        contactId: 'user-1',
        contactName: 'Alice',
        contactInitial: 'A',
        lastMessage: 'Hello',
        lastMessageTime: '2 min ago',
        unreadCount: 2,
        isOnline: true,
      );

      expect(history.id, equals('1'));
      expect(history.contactId, equals('user-1'));
      expect(history.contactName, equals('Alice'));
      expect(history.lastMessage, equals('Hello'));
      expect(history.unreadCount, equals(2));
      expect(history.isOnline, isTrue);
    });

    test('should create chat history with default values', () {
      final history = ChatHistory(
        id: '2',
        contactId: 'user-2',
        contactName: 'Bob',
        contactInitial: 'B',
        lastMessage: 'Hi',
        lastMessageTime: '5 min ago',
      );

      expect(history.unreadCount, equals(0));
      expect(history.isOnline, isFalse);
    });
  });
}

