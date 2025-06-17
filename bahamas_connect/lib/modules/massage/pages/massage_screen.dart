import 'dart:developer';
import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/calendar/pages/calendar_screen.dart';
import 'package:bahamas_connect/modules/massage/models/ChatListItem_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../main.dart';
import '../models/chat_model.dart';
import '../models/user_model.dart';
import '../provider/chat_provider.dart';
import 'chat_screen.dart';


class ChatListItem1 {
  final ImageProvider<Object> avatar;
  final String name;
  final String lastMessage;
  final int unreadCount;

  ChatListItem1({
    required this.avatar,
    required this.name,
    required this.lastMessage,
    required this.unreadCount,
  });
}

class MassageScreen extends StatefulWidget {
  const MassageScreen({super.key});
  @override
  State<MassageScreen> createState() => _HomeTwoState();
}

class _HomeTwoState extends State<MassageScreen> {
  // @override
  // void dispose() {
  //   super.dispose();
  // }
// @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//       WidgetsBinding.instance.addPostFrameCallback((_) async {
//         final chatProvider = Provider.of<ChatProvider>(context, listen: false);
//         final userId = sp?.getString(LocalConfig.userId);
//         // chatProvider.fetchAllUsers(userId);
//         // chatProvider.getRealTimeChatList(userId);
//         log("this is users Length ==> ${chatProvider.chatListItems.length}");
// //       messageProvider.
//       });
//
//   }
  @override
  Widget build(BuildContext context) {

    final chatProvider = Provider.of<ChatProvider>(context);
    final users = chatProvider.chatListItems;
    final userId = sp?.getString(LocalConfig.userId);

    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          title: const Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Massages',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: responsiveSize(8.0)),
              child: CircleAvatar(
                radius: responsiveSize(20),
                backgroundImage:
                AssetImage(AppAssets.user1) as ImageProvider<Object>?,
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    width: responsiveSize(10),
                    height: responsiveSize(10),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        body: Consumer<ChatProvider>(
          builder: (context, chatProvider,child) {
            return SingleChildScrollView(
              child: Column(
                children: [

                  const Padding(padding: EdgeInsets.only(top: 12)),
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          elevation: 1,
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.all(Radius.circular(9.0)),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: responsiveSize(8.0)),
                              child: TextField(
                                onChanged: (value) {
                                  chatProvider.updateSearchQuery(value);
                                },
                                decoration: InputDecoration(
                                  hintText: 'Search name,email,role',
                                  prefixIcon: const Icon(Icons.search),
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(responsiveSize(24.0)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Padding(
                        padding: EdgeInsets.only(right: responsiveSize(8.0)),
                        child: CircleAvatar(
                          radius: 26,
                          backgroundColor: const Color(0XFF00778B),
                          child: IconButton(
                            icon: const Icon(
                              Icons.filter_alt_outlined,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>
                                  EventCalendarPage()));
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.archive_outlined,
                          color: Color(0XFF00778B),
                          size: 30,
                        ),
                        SizedBox(width: 7),
                        Text('Archived',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 19)),
                      ],
                    ),
                  ),
                  SizedBox(height: responsiveSize(10.0)),

            chatProvider.isLoading ? Center(child: CircularProgressIndicator(),):
            StreamBuilder<List<ChatListItem>>(
              stream: chatProvider.getRealTimeChatList(userId),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  final chatListItems = snapshot.data!;
                  return ListView.builder(
                    itemCount: chatListItems.length ?? 0,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = snapshot.data![index]; // Use data from stream
                      return InkWell(
                        onTap: () {
                          final currentUserId = sp?.getString(LocalConfig.userId);
                          final chatId = chatProvider.generateChatId(currentUserId, item.userId);
                          chatProvider.markMessagesAsRead(chatId, currentUserId);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ChatScreen(
                                chatId: chatId,
                                senderId: currentUserId,
                                receiverId: item.userId,
                                receiverName: item.name,
                                receiverAvatar: item.image,
                              ),
                            ),
                          );
                        },
                        child: buildGroupChatItem(context, item, index, chatProvider, responsiveSize),
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return Text("Error: ${snapshot.error}");
                } else {
                  return Center(child: CircularProgressIndicator());
                }
              },
            ),
            ]
            ));
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: FloatingActionButton(
          onPressed: () {

          },
          backgroundColor: const Color(0XFFF97316),
          shape: const CircleBorder(),
          child: const Icon(Icons.add, size: 49, color: Colors.white),
        ),
      ),
    );
  }

  Widget buildGroupChatList(
      BuildContext context,
      ChatProvider chatProvider,
      double Function(double) responsiveSize,
      ) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => ChatScreen()),
        // );
      },
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: chatProvider.allUsers.length,
        itemBuilder: (context, index) {
          final item = chatProvider.allUsers[index];

          return Padding(
            padding: EdgeInsets.symmetric(vertical: responsiveSize(1.0)),
            child: buildGroupChatItem(
              context,
              item,
              index,
              chatProvider,
              responsiveSize,
            ),
          );
        },
      ),
    );  }

  Widget buildGroupChatItem(
      BuildContext context,
      item,
      int index,
      ChatProvider messageProvider,
      double Function(double) responsiveSize,
      ) {
    DateTime dateTime = DateTime.parse(item.lastMessageTime.toString());
    String formattedTime = DateFormat('HH:mm').format(dateTime);
    String formatChatTimestamp(DateTime messageTime) {
      final now = DateTime.now();
      final messageDate = DateTime(messageTime.year, messageTime.month, messageTime.day);
      final today = DateTime(now.year, now.month, now.day);
      final yesterday = today.subtract(Duration(days: 1));

      if (messageDate == today) {
        return DateFormat('HH:mm').format(messageTime); // "20:20"
      } else if (messageDate == yesterday) {
        return 'Yesterday ${DateFormat('HH:mm').format(messageTime)}'; // "Yesterday 20:20"
      } else {
        return DateFormat('dd MMM yyyy HH:mm').format(messageTime); // "10 Apr 2025 20:20"
      }
    }
    return Slidable(
      startActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) {},
            backgroundColor: const Color(0XFFF97316),
            foregroundColor: Colors.white,
            icon: Icons.push_pin,
          ),
        ],
      ),
      key: Key(item.name),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) async {
              bool? confirmDelete = await showDialog<bool>(
                context: context,
                builder: (BuildContext context) {
                  return
                    AlertDialog(
                    title: Column(
                      children: [
                        Image.asset(AppAssets.delete),
                        Text("Are you sure ",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
                      ],
                    ),
                    content: const Text(textAlign: TextAlign.center,
                        'Are you sure you want to delete this chat?'),
                    actions:[
                      Center(
                        child: TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all<Color>(const Color(0xFF00778B)),
                            padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
                              const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                            ),
                          ),
                          child: const Text(
                            'Yes, Confirm',
                            style: TextStyle(color: Colors.white, fontSize: 16.0),
                          ),
                        ),
                      )
                    ],
                  );
                },
              );
              // if (confirmDelete == true) {
              //   messageProvider.deleteMessage(chatId);
              // }
            },
            backgroundColor: const Color(0xFFFE4A49),
            foregroundColor: Colors.white,
            icon: Icons.delete,
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFFFFFFFF),
          // (index == 0 || index == 1)
              // ? const Color(0xFFF3F2FE)
              // : const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(responsiveSize(8.0)),
        ),
        padding: EdgeInsets.all(responsiveSize(8.0)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundImage: CachedNetworkImageProvider(item.image),
              radius: responsiveSize(25),
            ),
            SizedBox(width: responsiveSize(16.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: TextStyle(
                      fontSize: responsiveSize(16.0),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          item.lastMessage,
                          style: TextStyle(
                            fontSize: responsiveSize(14.0),
                            color: Colors.grey,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: responsiveSize(8.0)),

                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: responsiveSize(8.0)),
            if (index == 0 || index == 1)
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.only(bottom: responsiveSize(6.0)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (index == 0 || index == 1)
                        Text(

                          formatChatTimestamp(item.lastMessageTime) ??"20:20",
                          style: TextStyle(
                            fontSize: 12.0,
                            color: Colors.grey,
                          ),
                        )
                      else
                        const Text(
                          "",
                          style: TextStyle(
                            fontSize: 12.0,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      // Container(
                      //   padding: EdgeInsets.symmetric(
                      //     horizontal: responsiveSize(8),
                      //     vertical: responsiveSize(2),
                      //   ),
                      //   decoration: BoxDecoration(
                      //     color: Colors.orange,
                      //     borderRadius: BorderRadius.circular(responsiveSize(10)),
                      //   ),
                      //   constraints: const BoxConstraints(minWidth: 20),
                      //   child: Center(
                      //     child: Text(
                      //      "0",
                      //       // item.unreadCount > 999 ? '999+' : '${item.unreadCount}',
                      //       style: const TextStyle(
                      //         color: Colors.white,
                      //         fontSize: 12.0,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              )
            else
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.only(bottom: responsiveSize(6.0)),
                  child: Center(
                    child: Text(
                      formatChatTimestamp(item.lastMessageTime), // This is now redundant as it's already in the time/date section
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.0,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );  }
}

class CustomBottomNavigationBar extends StatefulWidget {
  final ValueChanged<int> onIndexChanged;

  const CustomBottomNavigationBar({super.key, required this.onIndexChanged});

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    widget.onIndexChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.0,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            index: 0,
            icon: Icons.widgets_outlined,
            label: 'Workspace',
          ),
          _buildNavItem(index: 1, icon: Icons.home_outlined, label: 'Home'),
          _buildNavItem(
            index: 2,
            icon: Icons.chat_bubble_outline,
            label: 'Chat',
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = _currentIndex == index;
    final Color color = isSelected ? Colors.deepOrange : Colors.grey[600]!;

    return InkWell(
      onTap: () => _onItemTapped(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28.0, color: color),
            const SizedBox(height: 4.0),
            Text(label, style: TextStyle(fontSize: 12.0, color: color)),
          ],
        ),
      ),
    );
  }
}

// ListView.builder(
// itemCount: users.length,
// shrinkWrap: true,
// physics: AlwaysScrollableScrollPhysics(),
// itemBuilder: (context, index) {
//
// ChatListItem user = users[index];
// return Slidable(
// startActionPane: ActionPane(
// motion: const ScrollMotion(),
// children: [
// SlidableAction(
// onPressed: (_) {},
// backgroundColor: const Color(0XFFF97316),
// foregroundColor: Colors.white,
// icon: Icons.push_pin,
// ),
// ],
// ),
// key: Key(user.name),
// endActionPane: ActionPane(
// motion: const ScrollMotion(),
// children: [
// SlidableAction(
// onPressed: (_) async {
// bool? confirmDelete = await showDialog<bool>(
// context: context,
// builder: (BuildContext context) {
// return
// AlertDialog(
// title: Column(
// children: [
// Image.asset(AppAssets.delete),
// Text("Are you sure ",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
// ],
// ),
// content: const Text(textAlign: TextAlign.center,
// 'Are you sure you want to delete this chat?'),
// actions:[
// Center(
// child: TextButton(
// onPressed: () => Navigator.of(context).pop(true),
// style: ButtonStyle(
// backgroundColor: WidgetStateProperty.all<Color>(const Color(0xFF00778B)),
// padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
// const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
// ),
// ),
// child: const Text(
// 'Yes, Confirm',
// style: TextStyle(color: Colors.white, fontSize: 16.0),
// ),
// ),
// )
// ],
// );
// },
// );
// // if (confirmDelete == true) {
// //   messageProvider.deleteMessage(chatId);
// // }
// },
// backgroundColor: const Color(0xFFFE4A49),
// foregroundColor: Colors.white,
// icon: Icons.delete,
// ),
// ],
// ),
// child: InkWell(
// onTap: () {
//
// final currentUserId = sp?.getString(LocalConfig.userId);
// final chatId = chatProvider.generateChatId(sp?.getString(LocalConfig.userId), user.userId);
//
// log("this is users image url &&  current user Id ==>  ==> ${user.userId} $currentUserId");
//
// chatProvider.markMessagesAsRead(chatId, currentUserId);
//
// Navigator.push(
// context,
// MaterialPageRoute(
// builder: (_) => ChatScreen(
// chatId:
// chatId,
// senderId:
// currentUserId,
// receiverId:
// user.userId,
// receiverName:
// user.name,
// receiverAvatar:
// user.image,
// ),
// ));
// },
// child: Container(
// decoration: BoxDecoration(
// color: (index == 0 || index == 1)
// ? Colors.orange[100]
//     : const Color(0xFFF3F2FE),
// borderRadius: BorderRadius.circular(responsiveSize(8.0)),
// ),
// padding: EdgeInsets.all(responsiveSize(8.0)),
// child: Row(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// CircleAvatar(
// backgroundImage: CachedNetworkImageProvider(user.image),
// radius: responsiveSize(25),
// ),
// SizedBox(width: responsiveSize(16.0)),
// Expanded(
// child: Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// Text(
// user.name,
// style: TextStyle(
// fontSize: responsiveSize(16.0),
// fontWeight: FontWeight.w500,
// ),
// ),
// Row(
// crossAxisAlignment: CrossAxisAlignment.end,
// children: [
// Expanded(
// child: Text(
// user.lastMessage ?? '',
// style: TextStyle(
// fontSize: responsiveSize(14.0),
// color: Colors.grey,
// ),
// overflow: TextOverflow.ellipsis,
// ),
// ),
// SizedBox(width: responsiveSize(8.0)),
// if (index == 0 || index == 1)
// Text(
// user.formattedTime,
// style: TextStyle(
// fontSize: 12.0,
// color: Colors.grey,
// ),
// )
// else
// const Text(
// "",
// style: TextStyle(
// fontSize: 12.0,
// color: Colors.grey,
// fontWeight: FontWeight.bold,
// ),
// ),
// ],
// ),
// ],
// ),
// ),
// SizedBox(width: responsiveSize(8.0)),
// user.unreadCount != 0 ? Align(
// alignment: Alignment.topRight,
// child: Padding(
// padding: EdgeInsets.only(bottom: responsiveSize(6.0)),
// child: Container(
// padding: EdgeInsets.symmetric(
// horizontal: responsiveSize(8),
// vertical: responsiveSize(2),
// ),
// decoration: BoxDecoration(
// color: Colors.orange,
// borderRadius: BorderRadius.circular(responsiveSize(10)),
// ),
// constraints: const BoxConstraints(minWidth: 20),
// child: Center(
// child: Text(
// // user.unreadCount.toString(),
// user.unreadCount > 999 ? '999+' : '${user.unreadCount}',
// style: const TextStyle(
// color: Colors.white,
// fontSize: 12.0,
// ),
// ),
// ),
// ),
// ),
// ): SizedBox(),
//
// ],
// ),
// ),
// ),
// );
// // InkWell(
// //   onTap: () {
// //     final currentUserId = sp?.getString(LocalConfig.userId);
// //     final chatId = chatProvider.generateChatId(sp?.getString(LocalConfig.userId), user.id);
// //
// //     log("this is users image url ==> ${user.id}");
// //
// //     Navigator.push(
// //         context,
// //         MaterialPageRoute(
// //         builder: (_) => ChatScreen(
// //           chatId:
// //           chatId,
// //               senderId:
// //               currentUserId,
// //              receiverId:
// //              user.id,
// //              receiverName:
// //              user.name,
// //                receiverAvatar:
// //                user.image,
// //             ),
// //     ));
// //   },
// //   child: ListTile(
// //   leading: CircleAvatar(backgroundImage: CachedNetworkImageProvider(user.image ?? "N/a",)),
// //   title: Text(user.name),
// //   subtitle: Text("Start a conversation"),
// //   ),
// // );
// },
//
// ),
