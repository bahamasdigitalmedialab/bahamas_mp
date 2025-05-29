import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/message_model.dart';
class MessageProvider with ChangeNotifier {
  List<ChatUser> _chatUsers = [];

  List<ChatUser> get chatUsers => _chatUsers;

  void addUser(ChatUser user) {
    _chatUsers.add(user);
    notifyListeners();
  }
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> fetchUsers() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('users').get();

      _chatUsers = snapshot.docs
          .map((doc) => ChatUser.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();

      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching users: $e');
    }
  }
  String generateChatId(String uid1, String uid2) {
    final sortedIds = [uid1, uid2]..sort();
    return '${sortedIds[0]}_${sortedIds[1]}';
  }

  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    required String receiverId,
    required String message,
    ChatMessage? replyTo,
  }) async {
    try {
      final messageData = {
        'senderId': senderId,
        'receiverId': receiverId,
        'content': message,
        'timestamp': FieldValue.serverTimestamp(),
        'isRead': false,
        if (replyTo != null)
          'replyTo': {
            'sender': replyTo.sender,
            'message': replyTo.message,
          },
      };

      await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .add(messageData);
    } catch (e) {
      debugPrint('Send message error: $e');
    }
  }

  Future<void> markMessagesRead({
    required String chatId,
    required String currentUserId,
  }) async {
    try {
      final unreadMessages = await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .where('receiverId', isEqualTo: currentUserId)
          .where('isRead', isEqualTo: false)
          .get();

      final batch = _firestore.batch();

      for (var doc in unreadMessages.docs) {
        batch.update(doc.reference, {'isRead': true});
      }

      await batch.commit();
    } catch (e) {
      debugPrint('Mark messages read error: $e');
    }
  }

  Future<void> updateMessage({
    required String chatId,
    required String messageId,
    required String updatedContent,
  }) async {
    try {
      await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .doc(messageId)
          .update({
        'content': updatedContent,
        'editedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Update message error: $e');
    }
  }

}