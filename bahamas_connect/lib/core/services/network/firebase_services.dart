import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../modules/massage/models/user_model.dart';

class FirebaseService {
  final CollectionReference users =
  FirebaseFirestore.instance.collection('users');

  Future<void> createUser(ChatUser user) async {
    await users.doc(user.id).set(user.toMap());
  }

  Stream<QuerySnapshot> getAllUsers(String currentUserId) {
    return users.where('uid', isNotEqualTo: currentUserId).snapshots();
  }

  Stream<QuerySnapshot> getChatMessages(String currentUser, String otherUser) {
    return FirebaseFirestore.instance
        .collection('chats')
        .where('participants', arrayContains: currentUser)
        .where('participants', arrayContains: otherUser)
        .snapshots();
  }

  Future<void> sendMessage(String chatId, Map<String, dynamic> data) async {
    if (chatId.isEmpty) {
      final docRef = FirebaseFirestore.instance.collection('chats').doc();
      await docRef.set({
        'participants': [data['senderId'], data['receiverId']],
      });
      await docRef.collection('messages').add(data);
    } else {
      await FirebaseFirestore.instance
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .add(data);
    }
  }

  Future<void> markAsRead(String chatId, String messageId) async {
    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .update({'isRead': true});
  }
  Future<void> deleteMessage(String chatId, String messageId) async {
    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .delete();
  }
  Stream<QuerySnapshot> getMessages(String chatId) {
    return FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  Future<void> sendMessageToChat(String chatId, Map<String, dynamic> data) async {
    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add(data);
  }
}