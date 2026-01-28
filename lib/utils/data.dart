import '../models/user.dart';
import '../models/chat_message.dart';
import '../models/chat_history.dart';

class DataProvider {
  static List<User> getUsers() {
    return [
      User(id: '1', name: 'Alice Johnson', isOnline: true, initial: 'A', lastActive: 'Online'),
      User(id: '2', name: 'Bob Smith', isOnline: false, initial: 'B', lastActive: '2 min ago'),
      User(id: '3', name: 'Carol Williams', isOnline: true, initial: 'C', lastActive: 'Online'),
      User(id: '4', name: 'David Brown', isOnline: false, initial: 'D', lastActive: '1 hour ago'),
      User(id: '5', name: 'Emma Davis', isOnline: true, initial: 'E', lastActive: 'Online'),
      User(id: '6', name: 'Frank Miller', isOnline: false, initial: 'F', lastActive: '5 min ago'),
      User(id: '7', name: 'Grace Wilson', isOnline: true, initial: 'G', lastActive: 'Online'),
      User(id: '8', name: 'Henry Moore', isOnline: false, initial: 'H', lastActive: null),
    ];
  }

  static List<ChatMessage> getChatMessages(String userId) {
    if (userId == '1') {
      return [
        ChatMessage(
          id: '1',
          senderId: '1',
          senderName: 'Alice Johnson',
          senderInitial: 'A',
          content: 'Hey! How are you doing?',
          timestamp: '10:30 AM',
          isMe: false,
        ),
        ChatMessage(
          id: '2',
          senderId: 'me',
          senderName: 'You',
          senderInitial: 'Y',
          content: "I'm doing great, thanks! How about you?",
          timestamp: '10:31 AM',
          isMe: true,
        ),
        ChatMessage(
          id: '3',
          senderId: '1',
          senderName: 'Alice Johnson',
          senderInitial: 'A',
          content: "Pretty good! Just wanted to check in about the project.",
          timestamp: '10:32 AM',
          isMe: false,
        ),
        ChatMessage(
          id: '4',
          senderId: 'me',
          senderName: 'You',
          senderInitial: 'Y',
          content: "Oh yes, I've been making good progress on it.",
          timestamp: '10:33 AM',
          isMe: true,
        ),
        ChatMessage(
          id: '5',
          senderId: 'me',
          senderName: 'You',
          senderInitial: 'Y',
          content: "Should be ready by tomorrow.",
          timestamp: '10:33 AM',
          isMe: true,
        ),
        ChatMessage(
          id: '6',
          senderId: '1',
          senderName: 'Alice Johnson',
          senderInitial: 'A',
          content: "That's awesome! Let me know if you need any help.",
          timestamp: '10:34 AM',
          isMe: false,
        ),
        ChatMessage(
          id: '7',
          senderId: 'me',
          senderName: 'You',
          senderInitial: 'Y',
          content: 'Will do, thanks!',
          timestamp: '10:35 AM',
          isMe: true,
        ),
      ];
    }
    return [];
  }

  static List<ChatHistory> getChatHistory() {
    return [
      ChatHistory(
        id: '1',
        contactId: '1',
        contactName: 'Alice Johnson',
        contactInitial: 'A',
        lastMessage: 'See you tomorrow!',
        lastMessageTime: '2 min ago',
        unreadCount: 2,
        isOnline: true,
      ),
      ChatHistory(
        id: '2',
        contactId: '2',
        contactName: 'Bob Smith',
        contactInitial: 'B',
        lastMessage: 'Thanks for the help',
        lastMessageTime: '10 min ago',
        unreadCount: 0,
        isOnline: false,
      ),
      ChatHistory(
        id: '3',
        contactId: '3',
        contactName: 'Carol Williams',
        contactInitial: 'C',
        lastMessage: "Let's catch up soon",
        lastMessageTime: '1 hour ago',
        unreadCount: 1,
        isOnline: false,
      ),
      ChatHistory(
        id: '4',
        contactId: '4',
        contactName: 'David Brown',
        contactInitial: 'D',
        lastMessage: 'Got it, thanks!',
        lastMessageTime: '3 hours ago',
        unreadCount: 0,
        isOnline: false,
      ),
      ChatHistory(
        id: '5',
        contactId: '5',
        contactName: 'Emma Davis',
        contactInitial: 'E',
        lastMessage: 'Perfect, see you then',
        lastMessageTime: '5 hours ago',
        unreadCount: 0,
        isOnline: false,
      ),
      ChatHistory(
        id: '6',
        contactId: '6',
        contactName: 'Frank Miller',
        contactInitial: 'F',
        lastMessage: 'That sounds great',
        lastMessageTime: 'Yesterday',
        unreadCount: 0,
        isOnline: false,
      ),
      ChatHistory(
        id: '7',
        contactId: '7',
        contactName: 'Grace Wilson',
        contactInitial: 'G',
        lastMessage: "I'll check it out",
        lastMessageTime: 'Yesterday',
        unreadCount: 0,
        isOnline: false,
      ),
      ChatHistory(
        id: '8',
        contactId: '8',
        contactName: 'Henry Moore',
        contactInitial: 'H',
        lastMessage: '',
        lastMessageTime: '2 days ago',
        unreadCount: 0,
        isOnline: false,
      ),
    ];
  }
}

