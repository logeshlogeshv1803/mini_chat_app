import '../models/user.dart';

class UserService {
  static final UserService _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  List<User> _users = [];
  int _nextId = 1;

  List<User> getUsers() {
    if (_users.isEmpty) {
      // Initialize with default users
      _users = [
        User(id: '1', name: 'Alice Johnson', isOnline: true, initial: 'A', lastActive: 'Online'),
        User(id: '2', name: 'Bob Smith', isOnline: false, initial: 'B', lastActive: '2 min ago'),
        User(id: '3', name: 'Carol Williams', isOnline: true, initial: 'C', lastActive: 'Online'),
        User(id: '4', name: 'David Brown', isOnline: false, initial: 'D', lastActive: '1 hour ago'),
        User(id: '5', name: 'Emma Davis', isOnline: true, initial: 'E', lastActive: 'Online'),
        User(id: '6', name: 'Frank Miller', isOnline: false, initial: 'F', lastActive: '5 min ago'),
        User(id: '7', name: 'Grace Wilson', isOnline: true, initial: 'G', lastActive: 'Online'),
        User(id: '8', name: 'Henry Moore', isOnline: false, initial: 'H', lastActive: null),
      ];
      _nextId = 9;
    }
    return List.unmodifiable(_users);
  }

  void addUser(String name) {
    if (name.trim().isEmpty) return;
    
    final initial = name.trim()[0].toUpperCase();
    final user = User(
      id: _nextId.toString(),
      name: name.trim(),
      initial: initial,
      isOnline: false,
      lastActive: 'Just now',
    );
    _users.insert(0, user);
    _nextId++;
  }

  User? getUserById(String id) {
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }
}

