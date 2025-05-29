import 'package:flutter/material.dart';

class ChatMessage {
  final String sender;
  final String message;
  final String time;
  final bool isYou;
  final String imageUrl;
  final ChatMessage? replyTo;

  ChatMessage({
    required this.sender,
    required this.message,
    required this.time,
    required this.isYou,
    required this.imageUrl,
    this.replyTo,
  });

  Map<String, dynamic> toMap() => {
    'sender': sender,
    'message': message,
    'time': time,
    'isYou': isYou,
    'imageUrl': imageUrl,
    'replyTo': replyTo?.toMap(),
  };

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      sender: map['sender'],
      message: map['message'],
      time: map['time'],
      isYou: map['isYou'],
      imageUrl: map['imageUrl'],
      replyTo: map['replyTo'] != null ? ChatMessage.fromMap(map['replyTo']) : null,
    );
  }
}


class ChatUser {
  final String id;
  final String name;
  final String email;
  final String messages;
  final String? image;

  ChatUser({
    required this.id,
    required this.name,
    required this.email,
    required this.messages,
    this.image,
  });

  // Add this factory constructor inside ChatUser class
  factory ChatUser.fromMap(Map<String, dynamic> data, String documentId) {
    return ChatUser(
      id: documentId,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      messages: data['messages'] ?? '',
      image: data['image'],
    );
  }
}


