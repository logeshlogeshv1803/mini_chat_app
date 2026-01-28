import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat_app/models/user.dart';

void main() {
  group('User Model Tests', () {
    test('should create user with all properties', () {
      final user = User(
        id: '1',
        name: 'Test User',
        initial: 'T',
        isOnline: true,
        lastActive: 'Online',
      );

      expect(user.id, equals('1'));
      expect(user.name, equals('Test User'));
      expect(user.initial, equals('T'));
      expect(user.isOnline, isTrue);
      expect(user.lastActive, equals('Online'));
    });

    test('should create user with minimal properties', () {
      final user = User(
        id: '2',
        name: 'Minimal User',
        initial: 'M',
      );

      expect(user.id, equals('2'));
      expect(user.name, equals('Minimal User'));
      expect(user.initial, equals('M'));
      expect(user.isOnline, isFalse);
      expect(user.lastActive, isNull);
    });
  });
}

