import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat_app/services/user_service.dart';

void main() {
  group('UserService Tests', () {
    late UserService userService;

    setUp(() {
      userService = UserService();
    });

    test('should return list of default users', () {
      final users = userService.getUsers();
      expect(users, isNotEmpty);
      expect(users.length, greaterThan(0));
    });

    test('should add a new user', () {
      final initialCount = userService.getUsers().length;
      userService.addUser('Test User');
      final updatedUsers = userService.getUsers();
      
      expect(updatedUsers.length, greaterThan(initialCount));
      expect(updatedUsers.any((user) => user.name == 'Test User'), isTrue);
    });

    test('should not add user with empty name', () {
      final initialCount = userService.getUsers().length;
      userService.addUser('');
      userService.addUser('   ');
      final updatedUsers = userService.getUsers();
      
      expect(updatedUsers.length, equals(initialCount));
    });

    test('should get user by id', () {
      final users = userService.getUsers();
      if (users.isNotEmpty) {
        final user = users.first;
        final foundUser = userService.getUserById(user.id);
        
        expect(foundUser, isNotNull);
        expect(foundUser?.id, equals(user.id));
        expect(foundUser?.name, equals(user.name));
      }
    });

    test('should return null for non-existent user id', () {
      final user = userService.getUserById('non-existent-id');
      expect(user, isNull);
    });

    test('should trim user name when adding', () {
      userService.addUser('  Trimmed User  ');
      final users = userService.getUsers();
      final addedUser = users.firstWhere((u) => u.name == 'Trimmed User');
      
      expect(addedUser.name, equals('Trimmed User'));
      expect(addedUser.name, isNot(contains('  ')));
    });

    test('should generate correct initial for user', () {
      userService.addUser('John Doe');
      final users = userService.getUsers();
      final user = users.firstWhere((u) => u.name == 'John Doe');
      
      expect(user.initial, equals('J'));
    });
  });
}

