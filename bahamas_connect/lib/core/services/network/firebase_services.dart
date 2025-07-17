import 'dart:developer';

import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../../main.dart';

class FirebaseService {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');
  final CollectionReference chats =
      FirebaseFirestore.instance.collection('chats');

  Stream<QuerySnapshot> getAllUsers(String currentUserId) {
    return users.where('uid', isNotEqualTo: currentUserId).snapshots();
  }

  Stream<DocumentSnapshot> getChat(String chatId) {
    return chats.doc(chatId).snapshots();
  }



  Future<void> archiveChat(String chatId, String userId) async {
    final DocumentReference chatRef = FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId);
    final DocumentSnapshot snapshot = await chatRef.get();

    if (snapshot.exists) {
      // final data = snapshot.data() as Map<String, dynamic>;
      // final archivedMap = Map<String, bool>.from(data['archived'] ?? {});
      // archivedMap[userId] = true;

      await chatRef.update({'archived': [userId]});
    }
  }

  Future<void> unarchiveChat(String chatId, String userId) async {
    final DocumentReference chatRef = FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId);
    final DocumentSnapshot snapshot = await chatRef.get();
    if (snapshot.exists) {
      // final data = snapshot.data() as Map<String, dynamic>;
      // final archivedMap = Map<String, bool>.from(data['archived'] ?? {});
      // archivedMap.remove(userId);
      await chatRef.update({
        'archived': FieldValue.arrayRemove([userId])
      });
    }
  }

  // Future<void> archiveChat(String chatId, String userId) async {
  //   final DocumentReference chatRef =
  //       FirebaseFirestore.instance.collection('chats').doc(chatId);
  //   final DocumentSnapshot snapshot = await chatRef.get();
  //
  //   if (snapshot.exists) {
  //     final data = snapshot.data() as Map<String, dynamic>;
  //     final archivedMap = Map<String, bool>.from(data['archived'] ?? {});
  //     archivedMap[userId] = true;
  //
  //     await chatRef.update({'archived': archivedMap});
  //   }
  // }
  //
  // Future<void> unarchiveChat(String chatId, String userId) async {
  //   final DocumentReference chatRef =
  //       FirebaseFirestore.instance.collection('chats').doc(chatId);
  //   final DocumentSnapshot snapshot = await chatRef.get();
  //
  //   if (snapshot.exists) {
  //     final data = snapshot.data() as Map<String, dynamic>;
  //     final archivedMap = Map<String, bool>.from(data['archived'] ?? {});
  //     archivedMap.remove(userId);
  //
  //     await chatRef.update({'archived': archivedMap});
  //   }
  // }

  Stream<QuerySnapshot> getMessages(String chatId) {
    return chats
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp')
        .snapshots();
  }
  Future<void> sendMessage(String chatId, Map<String, dynamic> data) async {
    final chatRef = FirebaseFirestore.instance.collection('chats').doc(chatId);
    final DocumentSnapshot snapshot = await chatRef.get();

    if (!snapshot.exists) {
      await chatRef.set({
        'participants': [data['senderId'], data['receiverId']],
        'lastMessage': data['message'],
        'archived' : List.empty(),
        'lastMessageTime': data['timestamp'],
        'perUserUnreadCount': {data['receiverId']: 1},
      });
    } else {
      final dataMap = snapshot.data() as Map<String, dynamic>;
      final Map<String, int> unreadCounts =
          Map<String, int>.from(dataMap['perUserUnreadCount'] ?? {});
      unreadCounts[data['receiverId']] =
          (unreadCounts[data['receiverId']] ?? 0) + 1;

      await chatRef.update({
        'lastMessage': data['message'],
        'lastMessageTime': data['timestamp'],
        'perUserUnreadCount': unreadCounts,
      });
    }

    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add(data);
  }

  Future<void> deleteMessage(String chatId, String messageID) async {
    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageID)
        .delete();
  }

  Future<void> deleteChat(String chatId) async {
    log("chat id ==> $chatId");
    await deleteCollection(chatId).then(
      (value) async {
        final collection = FirebaseFirestore.instance.collection('chats');
        var chats = await collection.get();
        print(chats);
        final batch = FirebaseFirestore.instance.batch();
        var filterChat = chats.docs.where((element) {
          print(element.id);
          return element.id == chatId;
        }).toList();
        for (var chat in filterChat) {
          batch.delete(chat.reference);
        }
        await batch.commit();
      },
    );

    // delete();
  }

  Future<void> deleteCollection(String chatID) async {
    final collection = FirebaseFirestore.instance
        .collection('chats')
        .doc(chatID)
        .collection('messages');
    final snapshots = await collection.get();

    final batch = FirebaseFirestore.instance.batch();

    for (var doc in snapshots.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
    if (snapshots.docChanges.isEmpty) {
      return; // Recursive call to delete next batch
    }
    await deleteCollection(chatID);
  }

  // Future<void> markMessagesAsRead(String chatId, String currentUserId) async {
  //   final chatRef = FirebaseFirestore.instance.collection('chats').doc(chatId);
  //   final DocumentSnapshot snapshot = await chatRef.get();
  //
  //   if (snapshot.exists) {
  //     final data = snapshot.data() as Map<String, dynamic>;
  //     final Map<String, int> unreadCounts =
  //         Map<String, int>.from(data['perUserUnreadCount'] ?? {});
  //
  //     unreadCounts[currentUserId] = 0;
  //
  //     await chatRef.update({'perUserUnreadCount': unreadCounts});
  //   }
  // }
  Future<void> updateUserStatus(bool isOnline) async {
    final userId = sp?.getString(LocalConfig.userId);
    final currentUser = userId;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUser)
        .update({
      'isOnline': isOnline,
      if (!isOnline) 'lastActive': DateTime.now(),
    });
  }
  Future<void> markMessagesAsRead(String chatId, String currentUserId) async {
    final chatRef = FirebaseFirestore.instance.collection('chats').doc(chatId);
    final messagesRef = chatRef.collection('messages');

    final QuerySnapshot snapshot = await messagesRef
        .where('receiverId', isEqualTo: currentUserId)
        .where('isRead', isEqualTo: false)
        .get();

    for (var doc in snapshot.docs) {
      await doc.reference.update({'isRead': true});
    }

    // Also update chat-level unread count
    final DocumentSnapshot chatSnapshot = await chatRef.get();
    if (chatSnapshot.exists) {
      final data = chatSnapshot.data() as Map<String, dynamic>;
      final Map<String, int> unreadCounts = Map<String, int>.from(
        data['perUserUnreadCount'] ?? {},
      );

      unreadCounts[currentUserId] = 0;

      await chatRef.update({'perUserUnreadCount': unreadCounts});
    }
  }


  Future<String> uploadImage(XFile image) async {
    final storageRef = FirebaseStorage.instance.ref();
    final imagePath =
        'chat_images/${DateTime.now().millisecondsSinceEpoch}.jpg';
    final imageRef = storageRef.child(imagePath);

    await imageRef.putFile(File(image.path));
    return await imageRef.getDownloadURL();
  }
}
