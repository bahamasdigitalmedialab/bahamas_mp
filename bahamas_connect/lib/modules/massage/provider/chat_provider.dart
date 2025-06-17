import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/main.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/services/network/firebase_services.dart';
import '../models/ChatListItem_model.dart';
import '../models/chat_model.dart';
import '../models/user_model.dart';

class ChatProvider with ChangeNotifier {
  final FirebaseService _service = FirebaseService();

  List<ChatUser> allUsers = [];
  List<ChatUser> chatUsers = [];
  final List<ChatListItem> chatListItems = [];
  List<ChatListItem> _filteredChatListItems = [];
  List<ChatListItem> get filteredChatListItems => _filteredChatListItems;

  void updateSearchQuery(String query) {
    query = query.toLowerCase();
    if (query.isEmpty) {
      _filteredChatListItems = chatListItems;
    } else {
      _filteredChatListItems = chatListItems.where((item) {
        return item.name.toLowerCase().contains(query) ||
            (item.lastMessage?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading =value;
    notifyListeners();
  }


  Future<String> uploadImageToFirebase(XFile image) async {
    log('this is upload image function ${image.path}');
    final storageRef = FirebaseStorage.instance.ref();
    final imagePath = 'chat_images/${DateTime.now().millisecondsSinceEpoch}';
    final imageRef = storageRef.child(imagePath);

    await imageRef.putFile(File(image.path));
    final imageUrl = await imageRef.getDownloadURL();
    log("image url ==> $imageUrl");
    return imageUrl;
  }

  Future<void> deleteMessage(String chatId, String messageId) async {
    await _service.deleteMessage(chatId, messageId);
    Navigator.of(navKey.currentContext!).pop;

  }
  Stream<QuerySnapshot> getMessages(String chatId) {
    return _service.getMessages(chatId);
  }
  String generateChatId(String userId1, String userId2) {
    // Ensure consistent order so chatId is same regardless of who sends first
    List<String> ids = [userId1, userId2]..sort();
    return ids.join("_");
  }
  Future<void> sendMessage(String chatId, Map<String, dynamic> messageData, {String? imageUrl}) async {
    final chatRef = FirebaseFirestore.instance.collection('chats').doc(chatId);

    // Set default values for the message type (text or image)
    messageData['type'] = imageUrl == null ? 'text' : 'image';
    messageData['imageUrl'] = imageUrl ?? '';

    // Create chat document if it doesn't exist
    final DocumentSnapshot snapshot = await chatRef.get();
    final String senderId = messageData['senderId'];
    final String receiverId = messageData['receiverId'];

    if (!snapshot.exists) {
      await chatRef.set({
        'participants': [messageData['senderId'], messageData['receiverId']],
        'lastMessage': messageData['message'],
        'lastMessageTime': messageData['timestamp'],
        'perUserUnreadCount': {receiverId: 1},
      });
    } else {
      final data = snapshot.data() as Map<String, dynamic>;
      final Map<String, int> unreadCounts = Map<String, int>.from(data['perUserUnreadCount'] ?? {});

      unreadCounts[receiverId] = (unreadCounts[receiverId] ?? 0) + 1;

      await chatRef.update({
        'lastMessage': messageData['message'],
        'lastMessageTime': messageData['timestamp'],
        'perUserUnreadCount': unreadCounts,
      });
    }

    // Save the message to Firestore
    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add(messageData);
  }
  // Future<void> sendMessage(String chatId, Map<String, dynamic> messageData) async {
  //   final chatRef = FirebaseFirestore.instance.collection('chats').doc(chatId);
  //
  //   // Create chat if not exists
  //   final DocumentSnapshot snapshot = await chatRef.get();
  //   final String senderId = messageData['senderId'];
  //   final String receiverId = messageData['receiverId'];
  //   if (!snapshot.exists) {
  //     await chatRef.set({
  //       'participants': [messageData['senderId'], messageData['receiverId']],
  //       'lastMessage': messageData['message'],
  //       'lastMessageTime': messageData['timestamp'],
  //       'perUserUnreadCount': {receiverId: 1},
  //       // 'unreadCount': 1,
  //     });
  //   } else {
  //     final data = snapshot.data() as Map<String, dynamic>;
  //     final Map<String, int> unreadCounts = Map<String, int>.from(data['perUserUnreadCount'] ?? {});
  //
  //     // Increment only for receiver
  //     unreadCounts[receiverId] = (unreadCounts[receiverId] ?? 0) + 1;
  //
  //     await chatRef.update({
  //       'lastMessage': messageData['message'],
  //       'lastMessageTime': messageData['timestamp'],
  //       'perUserUnreadCount': unreadCounts,
  //     });
  //   }
  //
  //   await FirebaseFirestore.instance
  //       .collection('chats')
  //       .doc(chatId)
  //       .collection('messages')
  //       .add(messageData);
  // }

  Future<void> fetchAllUsers(String currentUserId) async {

    final snapshot = await _service.getAllUsers(currentUserId).first;
    allUsers = snapshot.docs.map((doc) => ChatUser.fromMap(doc.data() as Map<String, dynamic>, doc.id)).toList();
    notifyListeners();
  }
  Stream<List<ChatListItem>> getRealTimeChatList(String currentUserId) {
    return FirebaseFirestore.instance
        .collection('users')
        .where('uid', isNotEqualTo: currentUserId)
        .snapshots()
        .asyncMap((snapshot) async {
      chatListItems.clear();
      for (var doc in snapshot.docs) {
        final userData = ChatUser.fromMap(doc.data(), doc.id);
        final String chatId = generateChatId(currentUserId, userData.id);

        final DocumentSnapshot chatSnapshot = await FirebaseFirestore.instance
            .collection('chats')
            .doc(chatId)
            .get();

        late Chat chatData;

        if (chatSnapshot.exists) {
          chatData = Chat.fromMap(chatSnapshot.data() as Map<String, dynamic>, chatSnapshot.id);
        } else {
          chatData = Chat(
            id: chatId,
            participants: [currentUserId, userData.id],
            lastMessage: "",
            perUserUnreadCount: {},
            lastMessageTime: DateTime.now(),
          );
        }

        final int currentUserUnreadCount = chatData.perUserUnreadCount[currentUserId] ?? 0;

        chatListItems.add(ChatListItem(
          userId: userData.id,
          name: userData.name,
          image: userData.image,
          lastMessage: chatData.lastMessage,
          currentUserUnreadCount: currentUserUnreadCount,
          lastMessageTime: chatData.lastMessageTime,
        ));
      }

      // Sort list by latest message time (descending)
      chatListItems.sort((a, b) {
        final timeA = a.lastMessageTime ?? DateTime.fromMillisecondsSinceEpoch(0);
        final timeB = b.lastMessageTime ?? DateTime.fromMillisecondsSinceEpoch(0);
        return timeB.compareTo(timeA);
      });

      setLoading(false);
      return chatListItems;
    });
  }
  // Future<List<ChatListItem>> getUsersWithChats(String currentUserId) async {
  //   setLoading(true);
  //
  //   final QuerySnapshot snapshot = await FirebaseFirestore.instance
  //       .collection('users')
  //       .where('uid', isNotEqualTo: currentUserId)
  //       .get();
  //
  //   // final List<ChatListItem> chatListItems = [];
  //   chatListItems.clear();
  //   for (var doc in snapshot.docs) {
  //     final userData = ChatUser.fromMap(doc.data() as Map<String, dynamic>, doc.id);
  //     setLoading(true);
  //     final chatId = generateChatId(currentUserId, userData.id);
  //     log("this is Users Info chatid $chatId / userId ==> ${userData.id} / currentUserId ==> $currentUserId");
  //
  //     final DocumentSnapshot chatSnapshot = await FirebaseFirestore.instance
  //         .collection('chats')
  //         .doc(chatId)
  //         .get();
  //
  //     late Chat chatData;
  //
  //     if (chatSnapshot.exists) {
  //       chatData = Chat.fromMap(chatSnapshot.data() as Map<String, dynamic>, chatSnapshot.id);
  //       notifyListeners();
  //
  //     } else {
  //       chatData = Chat(
  //         id: chatId,
  //         participants: [currentUserId, userData.id],
  //         lastMessage: "",
  //         unreadCount: 0,
  //         lastMessageTime: DateTime.now(),
  //       );
  //
  //
  //     }
  //
  //     chatListItems.add(ChatListItem(
  //       userId: userData.id,
  //       name: userData.name,
  //       image: userData.image,
  //       lastMessage: chatData.lastMessage,
  //       unreadCount: chatData.unreadCount,
  //       lastMessageTime: chatData.lastMessageTime,
  //     ));
  //
  //
  //     setLoading(false);
  //
  //
  //   }
  //
  //   return chatListItems;
  // }
  Stream<QuerySnapshot> getChats(String currentUser, String otherUser) {
    return _service.getChatMessages(currentUser, otherUser);
  }

  // Future<void> sendMessage(String senderId, String receiverId, String message) async {
  //   await _service.sendMessage("", {
  //     'senderId': senderId,
  //     'receiverId': receiverId,
  //     'message': message,
  //     'isRead': false,
  //     'timestamp': DateTime.now().millisecondsSinceEpoch,
  //   });
  // }

  // Future<void> markMessageRead(String chatId, String messageId) async {
  //   await _service.markAsRead(chatId, messageId);
  // }
  Future<void> markMessagesAsRead(String chatId, String currentUserId) async {
    final chatRef = FirebaseFirestore.instance.collection('chats').doc(chatId);
    await chatRef.update({
      'unreadCount': 0,
    });
  }
}