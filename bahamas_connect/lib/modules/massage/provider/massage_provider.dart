// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import '../../../core/services/network/firebase_services.dart';
// import '../models/message_model.dart';
//
//
// class ChatProvider with ChangeNotifier {
//   final FirebaseService _firebaseService = FirebaseService();
//   late User currentUser;
//
//   List<ChatMessage> _chats = [];
//   List<ChatMessage> get chats => _chats;
//
//   ChatProvider() {
//     init();
//   }
//
//   void init() async {
//     currentUser = FirebaseAuth.instance.currentUser!;
//     _setupChatsListener(currentUser.uid);
//   }
//
//   void _setupChatsListener(String userId) {
//     _firebaseService.getChats(userId).listen((snapshot) {
//       _chats = snapshot.docs.map((doc) => ChatMessage.fromMap(doc.data() as Map<String, dynamic>)).toList();
//       notifyListeners();
//     });
//   }
//
//   void sendChatMessage(ChatMessage message) async {
//     await _firebaseService.sendMessage(message);
//   }
//
//   void markMessageAsRead(String messageId) async {
//     await _firebaseService.markAsRead(messageId);
//   }
// }