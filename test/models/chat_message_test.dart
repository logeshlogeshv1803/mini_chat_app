import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat_app/models/chat_message.dart';

void main() {
  group('ChatMessage Model Tests', () {
    test('should create sender message', () {
      final message = ChatMessage(
        id: '1',
        senderId: 'me',
        senderName: 'You',
        senderInitial: 'Y',
        content: 'Hello',
        timestamp: '10:00 AM',
        isMe: true,
      );

      expect(message.id, equals('1'));
      expect(message.senderId, equals('me'));
      expect(message.senderName, equals('You'));
      expect(message.content, equals('Hello'));
      expect(message.isMe, isTrue);
    });

    test('should create receiver message', () {
      final message = ChatMessage(
        id: '2',
        senderId: 'user-1',
        senderName: 'Alice',
        senderInitial: 'A',
        content: 'Hi there',
        timestamp: '10:01 AM',
        isMe: false,
      );

      expect(message.id, equals('2'));
      expect(message.senderId, equals('user-1'));
      expect(message.senderName, equals('Alice'));
      expect(message.content, equals('Hi there'));
      expect(message.isMe, isFalse);
    });
  });
}

