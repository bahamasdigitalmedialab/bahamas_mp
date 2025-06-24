class ChatListItem {

  final String userId;

  final String name;
  final String image;
  final String? lastMessage;
  final int currentUserUnreadCount;
  final DateTime lastMessageTime;
  final bool isArchived; // ✅ Add this
  final bool isOnline;
  final DateTime? lastSeen;

  ChatListItem({
    required this.userId,

    required this.name,
    required this.image,
    this.lastMessage,
    required this.currentUserUnreadCount,
    required this.lastMessageTime,
    required this.isArchived, // ✅ Required
    required this.isOnline,
    this.lastSeen,
  });
}