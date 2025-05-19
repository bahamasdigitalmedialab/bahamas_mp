import 'package:flutter/material.dart';
import '../../../core/utils/app_assets.dart';
import '../pages/massage_screen.dart';

class GroupListProvider extends ChangeNotifier {
  List<ChatListItem1> chatItems = [
    ChatListItem1(
        avatar:  AssetImage(AppAssets.user1),
        name: 'Maria Rodriguez',
        lastMessage: "I’II finish the plumbing by",
        unreadCount: 1),
    ChatListItem1(
        avatar:  AssetImage(AppAssets.user1),
        name: 'Steve Svensson',
        lastMessage: "Wow Love it ",
        unreadCount: 1),
    ChatListItem1(
        avatar: const AssetImage(AppAssets.user1),
        name: 'Alex Johnson',
        lastMessage: "Wow Love it ",
        unreadCount:1),
    ChatListItem1(
        avatar: const AssetImage(AppAssets.user1),
        name: 'Alex Johnson',
        lastMessage: "Wow Love it ",
        unreadCount: 1),
    ChatListItem1(
        avatar: const AssetImage(AppAssets.user1),
        name: 'Group Name',
        lastMessage: "Wow Love it",
        unreadCount: 1),
    ChatListItem1(
        avatar: const AssetImage(AppAssets.user1),
        name: 'Group Name',
        lastMessage: "Wow Love it",
        unreadCount: 1),
    ChatListItem1(
        avatar: const AssetImage(AppAssets.user1),
        name: 'Untitled',
        lastMessage: "Wow Love it ",
        unreadCount: 1),
    ChatListItem1(
        avatar: const AssetImage(AppAssets.user1),
        name: 'Group Name',
        lastMessage: "Wow Love it ",
        unreadCount: 1),
  ];

  void removeItem(int index) {
    chatItems.removeAt(index);
    notifyListeners();
  }
}