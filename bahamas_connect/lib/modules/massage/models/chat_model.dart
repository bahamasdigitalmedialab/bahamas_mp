class Chat {
  final String id;
  final List<String> participants;
  final String lastMessage;
  final Map<String, int> perUserUnreadCount;
  final DateTime lastMessageTime;

  Chat({
    required this.id,
    required this.participants,
    required this.lastMessage,
    required this.perUserUnreadCount,
    required this.lastMessageTime,
  });

  factory Chat.fromMap(Map<String, dynamic> map, String id) {
    var countMap = map['perUserUnreadCount'] as Map<String, dynamic>? ?? {};
    Map<String, int> parsedCount = countMap.map((key, value) => MapEntry(key, value as int));

    return Chat(
      id: id,
      participants: List<String>.from(map['participants']),
      lastMessage: map['lastMessage'],
      perUserUnreadCount: parsedCount,
      // unreadCount: map['perUserUnreadCount'],
      lastMessageTime: DateTime.fromMillisecondsSinceEpoch(map['lastMessageTime']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'participants': participants,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime.millisecondsSinceEpoch,
      'perUserUnreadCount': perUserUnreadCount,
    };
  }
}