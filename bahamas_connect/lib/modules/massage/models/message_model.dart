import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/main.dart';
import 'package:intl/intl.dart';

class ChatMessage {
  final String id;
  final String? replyId;
  final String senderId;
  final String receiverId;
  final String text;
  final MessageType type;
  final String? imageUrl;
  final DateTime timestamp;
  final bool isRead;

  ChatMessage({
    required this.id,
    this.replyId,
    required this.senderId,
    required this.receiverId,
    required this.text,
    required this.type,
    this.imageUrl,
    required this.timestamp,
    this.isRead = false,
  });

  factory ChatMessage.fromMap(Map<String, dynamic> map, String id) {
    return ChatMessage(
      id: id,
      replyId: map['replyId'],
      senderId: map['senderId'],
      receiverId: map['receiverId'],
      text: map['message'] ?? '',
      type: map['type'] == 'image'
          ? MessageType.image
          : map['type'] == 'audio'
              ? MessageType.audio
              : MessageType.text,
      imageUrl: map['attachment'],
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      isRead: map['isRead'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'replyId': replyId,
      'receiverId': receiverId,
      'message': text,
      'type': type.toString(),
      'imageUrl': imageUrl,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'isRead': isRead,
    };
  }
}

enum MessageType { text, image, audio }
// class ChatMessage {
//   final String id;
//   final String sender;
//   final String receiver;
//   final String message;
//   final String time;
//   final bool isYou;
//   final String type; // 'text' or 'image'
//   final String imageUrl;
//   final DateTime timestamp;
//
//
//   ChatMessage({
//     required this.id,
//     required this.sender,
//     required this.receiver,
//     required this.message,
//     required this.time,
//     required this.isYou,
//     required this.type,
//     required this.imageUrl,
//     required this.timestamp,
//   });
//
//   factory ChatMessage.fromMap(Map<String, dynamic> map, String id) {
//     final timestamp = map['timestamp'] as int?;
//     final formattedTime = DateFormat('HH:mm').format(DateTime.fromMillisecondsSinceEpoch(timestamp ?? 0));
//
//     final currentUserId = sp?.getString(LocalConfig.userId);
//     final isYou = map['senderId'] == currentUserId;
//
//     return ChatMessage(
//       id: id,
//       sender: map['senderId'],
//       receiver: map['receiverId'],
//       message: map['message'] ?? '',
//       time: formattedTime,
//       isYou: isYou,
//       type: map['type'] ?? 'text',
//       imageUrl: map['imageUrl'] ?? '',
//       timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
//
//     );
//   }
// }
