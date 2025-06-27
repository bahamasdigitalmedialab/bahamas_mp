import 'package:cloud_firestore/cloud_firestore.dart';

class Chat {
  final String id;
  final List<String> participants;
  final String lastMessage;
  final Map<String, int> perUserUnreadCount;
  final DateTime lastMessageTime;
  final Map<String, bool> archived;

  Chat({
    required this.id,
    required this.participants,
    required this.lastMessage,
    required this.perUserUnreadCount,
    required this.lastMessageTime,
    required this.archived,
  });

  factory Chat.fromMap(Map<String, dynamic> map, String id) {
    var countMap = map['perUserUnreadCount'] as Map<String, dynamic>? ?? {};
    Map<String, int> parsedCount =
        countMap.map((key, value) => MapEntry(key, value is int ? value : 0));
    var archivedMap = map['archived'] as Map<String, dynamic>? ?? {};

    Timestamp timestamp;
    if (map['lastMessageTime'] is Timestamp) {
      timestamp = map['lastMessageTime'];
    } else if (map['lastMessageTime'] is int) {
      // If accidentally saved as int (millisecondsSinceEpoch)
      timestamp = Timestamp.fromMillisecondsSinceEpoch(map['lastMessageTime']);
    } else {
      timestamp = Timestamp.now(); // fallback
    }

    return Chat(
      id: id,
      participants: List<String>.from(map['participants']),
      lastMessage: map['lastMessage'] ?? '',
      perUserUnreadCount: parsedCount,
      lastMessageTime: timestamp.toDate(), // Convert to DateTime
      archived: archivedMap.map((key, value) => MapEntry(key, value == true)),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'participants': participants,
      'lastMessage': lastMessage,
      'lastMessageTime': Timestamp.fromDate(lastMessageTime),
      'perUserUnreadCount': perUserUnreadCount,
      'archived': archived,
    };
  }
}
