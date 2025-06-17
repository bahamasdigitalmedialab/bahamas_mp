import 'package:flutter/material.dart';

class ChatListItem {
  final String userId;
  final String name;
  final String image;
  final String? lastMessage;
  final int currentUserUnreadCount;
  final DateTime? lastMessageTime;

  ChatListItem({
    required this.userId,
    required this.name,
    required this.image,
    this.lastMessage,
    required this.currentUserUnreadCount,
    this.lastMessageTime,
  });
}