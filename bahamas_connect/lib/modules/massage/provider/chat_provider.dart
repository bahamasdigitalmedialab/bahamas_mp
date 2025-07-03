import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/core/utils/utils.dart';
import 'package:bahamas_connect/modules/file_upload/file_upload_response.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/services/network/firebase_services.dart';
import '../../../core/services/repository/fileupload_repo.dart';
import '../models/ChatListItem_model.dart';
import '../models/chat_model.dart';
import '../models/user_model.dart';

class ChatProvider with ChangeNotifier {
  TextEditingController messageController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  final FirebaseService _service = FirebaseService();
  ScrollController scrollController = ScrollController();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String _searchQuery = "";
  String _filterQuery = "";
  bool _showArchived = false;
  String? selectedMessageId;
  List<ChatUser> allUsers = [];
  List<ChatUser> get getAllUsers => allUsers;
  bool get showArchived => _showArchived;
  String get searchQuery => _searchQuery;
  String get filterQuery => _filterQuery;
  // Future<void> fetchAllUsers(String currentUserId) async {
  //   final snapshot = await _service.getAllUsers(currentUserId).first;
  //   allUsers = snapshot.docs.map((doc) => ChatUser.fromMap(doc.data(), doc.id)).toList();
  //   notifyListeners();
  // }
  void toggleArchiveView() {
    _showArchived = !_showArchived;
    notifyListeners();
  }

  onClickReply(String value) {
    selectedMessageId = value;
    notifyListeners();
  }

  onClearReply() {
    selectedMessageId = null;
    notifyListeners();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setFilterQuery(String value) {
    _filterQuery = value;
    notifyListeners();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getFilteredChats(
      String userId, String filterQuery) {
    Query<Map<String, dynamic>> query = FirebaseFirestore.instance
        .collection('chats')
        .where('participants', arrayContains: userId);

    switch (filterQuery) {
      case 'read':
        query = query.where('perUserUnreadCount.$userId', isEqualTo: 0);
        break;
      case 'unread':
        query = query.where('perUserUnreadCount.$userId', isGreaterThan: 0);
        break;
      // no filter applied
    }

    return query.snapshots();
  }

  Future<Directory?> getOrCreateDownloadSubdirectory() async {
    Directory? baseDir;
    try {
      if (Platform.isAndroid) {
        if (!await Permission.manageExternalStorage.request().isGranted) {
          return null;
        }
        baseDir = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        baseDir = await getApplicationDocumentsDirectory();
      }
      if (baseDir == null) return null;
      final Directory targetDir = Directory(baseDir.path);
      if (!await targetDir.exists()) {
        await targetDir.create(recursive: true);
      } else {}

      return targetDir;
    } catch (e) {
      return null;
    }
  }

  Future<void> downloadFile(BuildContext context, String imageUrl) async {
    final status = await Utils.requestStoragePermission();
    if (status.isGranted) {
      try {
        final response = await http.get(Uri.parse(imageUrl));
        if (response.statusCode != 200) {
          throw Exception("Failed to load audio");
        }
        final dirc = await getOrCreateDownloadSubdirectory();
        final filePath = '${dirc!.path}/${imageUrl.split('/').last}';
        print(filePath);
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);

        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text("Download started",)),
        // );
        Utils.actionSnackBar(
          "file Downloaded",
          SnackBarAction(
            label: "Open",
            onPressed: () {
              OpenFile.open(filePath); // Opens file using open_file package
            },
          ),
          context,

          // NavigatorService.navigatorKey.currentContext!
        );
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Failed to start download")));
      }
    } else if (status.isDenied) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Storage permission denied")));
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please grant storage permission from settings"),
        ),
      );
    }
  }

  void clearSearchQuery() {
    searchController.text = "";
    searchController.clear();
    _searchQuery = "";
    notifyListeners();
  }

  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> archiveChat(String chatId, String userId) async {
    await _service.archiveChat(chatId, userId);
  }

  Future<void> unarchiveChat(String chatId, String userId) async {
    await _service.unarchiveChat(chatId, userId);
  }

  Stream<QuerySnapshot> getMessages(String chatId) {
    return _service.getMessages(chatId);
  }

  int _totalUnreadMessages = 0;
  int get totalUnreadMessages => _totalUnreadMessages;

  void setTotalUnreadMessages(int value) {
    _totalUnreadMessages = value;
    notifyListeners();
  }

  String formatLastActive(DateTime? lastActive) {
    if (lastActive == null) return 'Offline';

    final now = DateTime.now();
    final difference = now.difference(lastActive);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes} min ago';
    if (difference.inHours < 24) return '${difference.inHours} hr ago';
    if (difference.inDays < 7) return '${difference.inDays} day ago';
    return DateFormat('dd MMM').format(lastActive);
  }

  // String getReceiverStatus(String receiverId) {
  //   final ChatUser? user = allUsers.firstWhereOrNull((u) => u.id == receiverId);
  //   if (user == null) return "Offline";
  //   return user.isOnline ? 'Online' : 'Last seen ${formatLastActive(user.lastActive)}';
  // }
  String generateChatId(String userId1, String userId2) {
    List<String> ids = [userId1, userId2]..sort();
    return ids.join("_");
  }

  XFile? pickedImage;
  clearImage() {
    messageController.clear();
    pickedImage = null;
    notifyListeners();
  }

  Future<FileUploadResponse> uploadSelectedFile(String type, File file) async {
    // if (_selectedFile == null) return;

    final service = FileUploadService();
    try {
      final result = await service.uploadFile(file, type);
      // _uploadedFile = file;
      return result;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> sendMessage(String chatId, Map<String, dynamic> messageData,
      {String? imageUrl}) async {
    await _service.sendMessage(chatId, messageData);

    clearImage();
  }

  Future<void> deleteMessage(
    String chatId,
    String messageId,
  ) async {
    await _service.deleteMessage(chatId, messageId);
    clearImage();
  }

  Future<void> deleteChat(
    String chatId,
  ) async {
    await _service.deleteChat(chatId);
    clearImage();
  }

  Future<void> markMessagesAsRead(String chatId, String currentUserId) async {
    await _service.markMessagesAsRead(chatId, currentUserId);
  }

  List<ChatListItem> userChats = [];
  Stream<List<ChatListItem>> getRealTimeChatList(String currentUserId) {
    return FirebaseFirestore.instance
        .collection('users')
        .where('uid', isNotEqualTo: currentUserId)
        .snapshots()
        .asyncMap((snapshot) async {
      List<ChatListItem> items = [];
      int totalUnread = 0;
      for (var doc in snapshot.docs) {
        final userData = ChatUser.fromMap(doc.data(), doc.id);
        final String chatId = generateChatId(currentUserId, userData.id);

        final DocumentSnapshot chatSnapshot = await FirebaseFirestore.instance
            .collection('chats')
            .doc(chatId)
            .get();

        late Chat chatData;
        if (chatSnapshot.exists) {
          chatData = Chat.fromMap(
              (chatSnapshot.data() as Map<String, dynamic>), chatSnapshot.id);
        } else {
          chatData = Chat(
            id: chatId,
            participants: [currentUserId, userData.id],
            lastMessage: "",
            perUserUnreadCount: {},
            lastMessageTime: DateTime.now(),
            archived: {},
          );
        }
        // final int currentUserUnreadCount = chatData.perUserUnreadCount[currentUserId] ?? 0;
        // Skip archived chats unless user wants to see them
        final isArchived = chatData.archived[currentUserId] ?? false;
        if (_showArchived != isArchived) continue;

        final int currentUserUnreadCount =
            chatData.perUserUnreadCount[currentUserId] ?? 0;
        totalUnread += currentUserUnreadCount;
        items.add(ChatListItem(
          userId: userData.id,
          name: userData.name,
          image: userData.image,
          lastMessage: chatData.lastMessage,
          currentUserUnreadCount: currentUserUnreadCount,
          lastMessageTime: chatData.lastMessageTime,
          isArchived: isArchived,
          isOnline: userData.isOnline,
          lastSeen: userData.lastActive,
        ));
      }
      notifyListeners();

      // 🔍 Apply search filter
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        items = items.where((item) {
          final nameMatch = item.name.toLowerCase().contains(query);
          final messageMatch =
              item.lastMessage?.toLowerCase().contains(query) ?? false;
          return nameMatch || messageMatch;
        }).toList();
      }
      setTotalUnreadMessages(totalUnread);
      // 📅 Sort by latest message
      items.sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
      userChats = items;
      notifyListeners();
      return items;
    });
  }

  Future<String> uploadImageToFirebase(XFile image) async {
    return await _service.uploadImage(image);
  }
}
