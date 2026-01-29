import 'package:flutter/material.dart';
import '../models/chat_history.dart';
import '../services/chat_service.dart';
import '../widgets/avatar_widget.dart';
import 'chat_screen.dart';
import '../services/user_service.dart';

class ChatHistoryScreen extends StatefulWidget {
  const ChatHistoryScreen({super.key});

  @override
  State<ChatHistoryScreen> createState() => _ChatHistoryScreenState();
}

class _ChatHistoryScreenState extends State<ChatHistoryScreen> {
  final ChatService _chatService = ChatService();
  final UserService _userService = UserService();

  @override
  Widget build(BuildContext context) {
    final chatHistory = _chatService.getChatHistory();
    
    if (chatHistory.isEmpty) {
      return Container(
        color: Colors.white,
        child: Center(
          child: Text(
            'No chat history yet',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }
    
    return Container(
      color: Colors.white,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: chatHistory.length,
        itemBuilder: (context, index) {
          final history = chatHistory[index];
          return _buildChatHistoryItem(context, history);
        },
      ),
    );
  }

  Widget _buildChatHistoryItem(BuildContext context, ChatHistory history) {
    return InkWell(
      onTap: () {
        final user = _userService.getUserById(history.contactId);
        if (user != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatScreen(user: user),
            ),
          ).then((_) {
            // Refresh when returning from chat
            setState(() {});
          });
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            AvatarWidget(
              initial: history.contactInitial,
              size: 50,
              color: _getGreenColorForInitial(history.contactInitial),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          history.contactName,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        history.lastMessageTime,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          history.lastMessage,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (history.unreadCount > 0)
                        Container(
                          margin: EdgeInsets.only(left: 8),
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${history.unreadCount}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getGreenColorForInitial(String initial) {
    final colors = [
      Color(0xFF4CAF50), // Green
      Color(0xFF8BC34A), // Light Green
      Color(0xFF66BB6A), // Green variant
      Color(0xFF81C784), // Light Green variant
      Color(0xFFA5D6A7), // Lighter Green
      Color(0xFFC8E6C9), // Very Light Green
      Color(0xFF689F38), // Dark Green
      Color(0xFF558B2F), // Darker Green
    ];
    final index = initial.codeUnitAt(0) % colors.length;
    return colors[index];
  }
}
