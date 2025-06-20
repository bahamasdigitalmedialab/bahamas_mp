import 'package:cloud_firestore/cloud_firestore.dart';

class ChatUser {
  final String id;
  final String email;
  final String name;
  final String image;
  final String fcmToken;
  final bool isOnline;
  final DateTime? lastActive;

  ChatUser({
    required this.id,
    required this.email,
    required this.name,
    required this.image,
    required this.fcmToken,
    required this.isOnline,
    required this.lastActive,
  });

  factory ChatUser.fromMap(Map<String, dynamic> map, String id) {
    return ChatUser(
      id: id,
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      image: map['image'] ?? '',
      fcmToken: map['fcmToken'] ?? '',
      isOnline: map['isOnline'] ?? false,
      lastActive: map['lastActive'] is Timestamp
          ? (map['lastActive'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'image': image,
      'fcmToken': fcmToken,
      'isOnline': isOnline,
      'lastActive': lastActive ?? Timestamp.now(),
    };
  }
}