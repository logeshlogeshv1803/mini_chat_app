class User {
  final String id;
  final String name;
  final String? lastActive;
  final bool isOnline;
  final String initial;

  User({
    required this.id,
    required this.name,
    this.lastActive,
    this.isOnline = false,
    required this.initial,
  });
}

