import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/main.dart';
import 'package:intl/intl.dart';
//
// class ChatMessage {
//   final String id;
//   final String senderId;
//   final String receiverId;
//   final String message;
//   final bool isRead;
//   final DateTime timestamp;
//
//   ChatMessage({
//     required this.id,
//     required this.senderId,
//     required this.receiverId,
//     required this.message,
//     required this.isRead,
//     required this.timestamp,
//   });
//
//   factory ChatMessage.fromMap(Map<String, dynamic> map, String id) {
//     return ChatMessage(
//       id: id,
//       senderId: map['senderId'],
//       receiverId: map['receiverId'],
//       message: map['message'],
//       isRead: map['isRead'] ?? false,
//       timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
//     );
//   }
//
//   Map<String, dynamic> toMap() {
//     return {
//       'senderId': senderId,
//       'receiverId': receiverId,
//       'message': message,
//       'isRead': isRead,
//       'timestamp': timestamp.millisecondsSinceEpoch,
//     };
//   }
// final userId = sp?.getString(LocalConfig.userId);
//   // Helper to determine if it's current user
//   bool get isYou => senderId == userId;
//
//   String get time =>
//       "${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}";
//
//   String get sender => isYou ? "You" : "Them"; // You can replace with actual name
// }
class ChatMessage {
  final String id;
  final String sender;
  final String receiver;
  final String message;
  final String time;
  final bool isYou;
  final String type; // 'text' or 'image'
  final String imageUrl;
  final DateTime timestamp;


  ChatMessage({
    required this.id,
    required this.sender,
    required this.receiver,
    required this.message,
    required this.time,
    required this.isYou,
    required this.type,
    required this.imageUrl,
    required this.timestamp,
  });

  factory ChatMessage.fromMap(Map<String, dynamic> map, String id) {
    final timestamp = map['timestamp'] as int?;
    final formattedTime = DateFormat('HH:mm').format(DateTime.fromMillisecondsSinceEpoch(timestamp ?? 0));

    final currentUserId = sp?.getString(LocalConfig.userId);
    final isYou = map['senderId'] == currentUserId;

    return ChatMessage(
      id: id,
      sender: map['senderId'],
      receiver: map['receiverId'],
      message: map['message'] ?? '',
      time: formattedTime,
      isYou: isYou,
      type: map['type'] ?? 'text',
      imageUrl: map['imageUrl'] ?? '',
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),

    );
  }
}