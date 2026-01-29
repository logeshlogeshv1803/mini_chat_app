import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/user_service.dart';
import '../widgets/avatar_widget.dart';
import '../widgets/segmented_control.dart';
import 'chat_screen.dart';
import 'chat_history_screen.dart';

class UsersListScreen extends StatefulWidget {
  const UsersListScreen({super.key});

  @override
  State<UsersListScreen> createState() => _UsersListScreenState();
}

class _UsersListScreenState extends State<UsersListScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final ScrollController _usersScrollController = ScrollController();
  final ScrollController _historyScrollController = ScrollController();
  final UserService _userService = UserService();

  @override
  void initState() {
    super.initState();
    tabController = TabController(
      length: 2,
      animationDuration: const Duration(milliseconds: 300),
      vsync: this,
    );

    tabController.addListener(() {
      if (mounted) {
        setState(() {
          // Update state when tab changes
        });
      }
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    _usersScrollController.dispose();
    _historyScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        bottom: false,
        child: Column(
          children: [
            // Fixed AppBar with Segmented Control
            Container(
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 8), // Gap above the controller
                        CustomSegmentedControl(
                          selectedIndex: tabController.index,
                          onChanged: (index) {
                            tabController.animateTo(index);
                            setState(() {});
                          },
                          options: ['Users', 'Chat History'],
                        ),
                        SizedBox(height: 8),
                      ],
                    ),
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: Colors.grey[300],
                  ),
                ],
              ),
            ),
            // Content Area
            Expanded(
              child: IndexedStack(
                index: tabController.index,
                children: [
                  _buildUsersList(),
                  _buildChatHistoryList(),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: tabController.index == 0
          ? FloatingActionButton(
              onPressed: _showAddUserDialog,
              backgroundColor: Color(0xFF1565C0), // Dark blue
              shape: CircleBorder(),
              child: Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }

  Widget _buildUsersList() {
    final users = _userService.getUsers();
    
    return Container(
      color: Colors.white,
      child: ListView.builder(
        controller: _usersScrollController,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return _buildUserItem(user);
        },
      ),
    );
  }

  Widget _buildUserItem(User user) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(user: user),
          ),
        ).then((_) {
          // Refresh when returning from chat
          setState(() {});
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            AvatarWidget(
              initial: user.initial,
              size: 50,
              showOnlineIndicator: user.isOnline,
              useVioletColors: true,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    user.lastActive ?? '',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatHistoryList() {
    // Chat history doesn't scroll AppBar away
    return ChatHistoryScreen();
  }

  void _showAddUserDialog() {
    final nameController = TextEditingController();
    
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 8,
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Decorative icon
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Color(0xFF1565C0).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person_add,
                    color: Color(0xFF1565C0),
                    size: 30,
                  ),
                ),
                SizedBox(height: 16),
                // Title
                Text(
                  'Add New User',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Enter the name of the user you want to add',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                // Input field
                TextField(
                  controller: nameController,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'User name',
                    prefixIcon: Icon(Icons.person, color: Color(0xFF1565C0)),
                    filled: true,
                    fillColor: Colors.grey[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF1565C0), width: 2),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                  onSubmitted: (_) {
                    final name = nameController.text.trim();
                    if (name.isNotEmpty) {
                      _userService.addUser(name);
                      Navigator.pop(context);
                      setState(() {});
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('User added: $name'),
                          duration: Duration(seconds: 2),
                          backgroundColor: Color(0xFF1565C0),
                        ),
                      );
                    }
                  },
                ),
                SizedBox(height: 20),
                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        final name = nameController.text.trim();
                        if (name.isNotEmpty) {
                          _userService.addUser(name);
                          Navigator.pop(context);
                          setState(() {});
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('User added: $name'),
                              duration: Duration(seconds: 2),
                              backgroundColor: Color(0xFF1565C0),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF1565C0),
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 2,
                      ),
                      child: Text(
                        'Add User',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
