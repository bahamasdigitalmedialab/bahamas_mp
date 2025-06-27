import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../main.dart';
import '../../home/provider/dashboard_provider.dart';
import '../../my_profile/provider/profile_provider.dart';
import '../provider/chat_provider.dart';
import 'chat_screen.dart';

class MessageScreen extends StatelessWidget {
  MessageScreen({Key? key}) : super(key: key);
  String formatChatTimestamp(DateTime? messageTime) {
    if (messageTime == null) return '';

    final now = DateTime.now();
    final messageDate =
        DateTime(messageTime.year, messageTime.month, messageTime.day);
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(Duration(days: 1));

    if (messageDate.compareTo(today) == 0) {
      // Today
      return DateFormat('hh:mm a').format(messageTime); // "11:20 AM"
    } else if (messageDate.compareTo(yesterday) == 0) {
      // Yesterday
      return 'Yesterday'; // "Yesterday 11:20 AM"
      // return 'Yesterday ${DateFormat('hh:mm a').format(messageTime)}'; // "Yesterday 11:20 AM"
    } else if (messageDate.isAfter(yesterday.subtract(Duration(days: 6)))) {
      // Earlier this week
      return DateFormat('EEEE').format(messageTime);
      // return '${DateFormat('EEEE').format(messageTime)} ${DateFormat('hh:mm a').format(messageTime)}';
      // "Monday 11:30 AM"
    } else {
      // Older than a week
      return DateFormat('MMM d').format(messageTime); // "Apr 5, 11:30 AM"
      // return DateFormat('MMM d, hh:mm a').format(messageTime); // "Apr 5, 11:30 AM"
    }
  }

  @override
  Widget build(BuildContext context) {
    // TextEditingController searchController = TextEditingController();
    final chatProvider = Provider.of<ChatProvider>(context);
    final profile = context.watch<ProfileProvider>();
    final userId = sp?.getString("userId");
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        final provider = Provider.of<DashboardProvider>(context, listen: false);
        provider.setSelectedIndex(0);
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Container(
            height: 100,
            padding: const EdgeInsets.only(top: 30, left: 15, right: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Messages',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                // Your Actions (user avatar)
                Consumer<ProfileProvider>(
                  builder: (context, value, child) {
                    final profile = value.profile?.data;
                    return CircleAvatar(
                      radius: responsiveSize(25),
                      // backgroundImage: CachedNetworkImageProvider(profile.profileImage
                      //
                      // ),
                      child: Stack(
                        children: [
                          Center(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: CachedNetworkImage(
                                imageUrl: profile?.image ?? '',
                                placeholder: (context, url) => Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  height: 100,
                                  width: 100,
                                  color: Color(0xffEAF7FB),
                                  child: Icon(
                                    Icons.person,
                                    size: 25,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: Container(
                              width: responsiveSize(10),
                              height: responsiveSize(10),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 1),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        body: Consumer<ChatProvider>(
          builder: (context, value, child) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                children: [
                  const Padding(padding: EdgeInsets.only(top: 12)),
                  Row(
                    children: [
                      Expanded(
                          flex: 5,
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: responsiveSize(8.0)),
                                child: BahamasTextFormField(
                                  controller: value.searchController,
                                  hintText: 'Search name, email, or role',
                                  onChanged: (query) {
                                    value.setSearchQuery(query);
                                  },
                                  isValidator: false,
                                  suffixIcon: value.searchQuery.trim().isEmpty
                                      ? SizedBox()
                                      : InkWell(
                                          onTap: () {
                                            value.clearSearchQuery();
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.clear,
                                                  size: 15.51,
                                                  color: Color(0XFF0D0221),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Image.asset(
                                          AppAssets.search2,
                                          width: 15.51,
                                          height: 15.51,
                                          color: Color(0XFF0D0221),
                                        ),
                                      ],
                                    ),
                                  ),
                                )),
                          )),
                      Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: () {
                            showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                      content: Column(
                                        spacing: 10,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text("Apply Chat Filters"),
                                          BahamasButton(
                                              onTap: () {
                                                value.setFilterQuery('read');
                                                Navigator.of(context).pop();
                                              },
                                              height: 30,
                                              buttonText: "Show OnlyRead"),
                                          BahamasButton(
                                              onTap: () {
                                                value.setFilterQuery('unread');
                                                Navigator.of(context).pop();
                                              },
                                              height: 30,
                                              buttonText: "Show Only Unread"),
                                          BahamasButton(
                                              onTap: () {
                                                value.setFilterQuery('');
                                                Navigator.of(context).pop();
                                              },
                                              height: 30,
                                              buttonText: "Clear Filter"),
                                        ],
                                      ),
                                    ));
                          },
                          child: Padding(
                            padding:
                                EdgeInsets.only(right: responsiveSize(8.0)),
                            child: CircleAvatar(
                              radius: 25,
                              backgroundColor: const Color(0XFF00778B),
                              child: Image.asset(
                                AppAssets.filterIcon,
                                width: 18,
                                height: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 1),
                  InkWell(
                    onTap: () {
                      // chatProvider.toggleArchiveView();
                    },
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.archive_outlined,
                            color: Color(0XFF00778B),
                            size: 30,
                          ),
                          SizedBox(width: 7),
                          Text("Archived",
                              // chatProvider.showArchived
                              //     ? "Hide Archived"
                              //     : "Show Archived",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 19)),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: responsiveSize(1.0)),
                  (value.searchQuery.trim().trim().isNotEmpty)
                      ? StreamBuilder(
                          stream: FirebaseFirestore.instance
                              .collection('users')
                              .where('uid', isNotEqualTo: userId)
                              .snapshots(),
                          builder: (context, snapshot) => (!snapshot.hasData)
                              ? Column(
                                  children: [
                                    Center(
                                      child: CircularProgressIndicator(),
                                    )
                                  ],
                                )
                              : ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: snapshot.data!.docs.isEmpty
                                      ? 0
                                      : snapshot.data!.docs
                                          .where(
                                            (element) => element
                                                .data()['name']
                                                .toString()
                                                .toLowerCase()
                                                .contains(value.searchQuery
                                                    .trim()
                                                    .trim()
                                                    .toLowerCase()),
                                          )
                                          .toList()
                                          .length,
                                  itemBuilder: (context, index) {
                                    return (!snapshot.hasData)
                                        ? Column(
                                            children: [
                                              Center(
                                                child:
                                                    CircularProgressIndicator(),
                                              )
                                            ],
                                          )
                                        : GestureDetector(
                                            onTap: () {
                                              var chatId = value.generateChatId(
                                                  userId,
                                                  snapshot.data!.docs
                                                      .where(
                                                        (element) => element
                                                            .data()['name']
                                                            .toString()
                                                            .toLowerCase()
                                                            .contains(value
                                                                .searchQuery
                                                                .trim()
                                                                .trim()
                                                                .toLowerCase()),
                                                      )
                                                      .toList()[index]
                                                      .id);
                                              value.markMessagesAsRead(
                                                  chatId, userId);
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (_) => ChatScreen(
                                                      chatId: chatId,
                                                      senderId: userId,
                                                      receiverId: snapshot
                                                          .data!.docs
                                                          .where(
                                                            (element) => element
                                                                .data()['name']
                                                                .toString()
                                                                .toLowerCase()
                                                                .contains(value
                                                                    .searchQuery
                                                                    .trim()
                                                                    .toLowerCase()),
                                                          )
                                                          .toList()[index]
                                                          .id,
                                                      receiverName: snapshot
                                                          .data!.docs
                                                          .where(
                                                            (element) => element
                                                                .data()['name']
                                                                .toString()
                                                                .toLowerCase()
                                                                .contains(value
                                                                    .searchQuery
                                                                    .trim()
                                                                    .toLowerCase()),
                                                          )
                                                          .toList()[index]
                                                          .data()['name'],
                                                      receiverAvatar: snapshot
                                                          .data!.docs
                                                          .where(
                                                            (element) => element
                                                                .data()['name']
                                                                .toString()
                                                                .toLowerCase()
                                                                .contains(value
                                                                    .searchQuery
                                                                    .trim()
                                                                    .toLowerCase()),
                                                          )
                                                          .toList()[index]
                                                          .data()['image'],
                                                    ),
                                                  ));
                                            },
                                            child: buildChatUserItem(
                                                context,
                                                snapshot.data!.docs
                                                    .where(
                                                      (element) => element
                                                          .data()['name']
                                                          .toString()
                                                          .toLowerCase()
                                                          .contains(value
                                                              .searchQuery
                                                              .trim()
                                                              .toLowerCase()),
                                                    )
                                                    .toList()[index]
                                                    .data()['name'],
                                                "",
                                                "",
                                                snapshot.data!.docs
                                                    .where(
                                                      (element) => element
                                                          .data()['name']
                                                          .toString()
                                                          .toLowerCase()
                                                          .contains(value
                                                              .searchQuery
                                                              .trim()
                                                              .toLowerCase()),
                                                    )
                                                    .toList()[index]
                                                    .data()['image'],
                                                value),
                                          );
                                  }),
                        )
                      : StreamBuilder(
                          stream: FirebaseFirestore.instance
                              .collection('chats')
                              .where('participants', arrayContains: userId)
                              .snapshots(),
                          builder: (context, snapshot) => (!snapshot.hasData)
                              ? Column(
                                  children: [
                                    Center(
                                      child: CircularProgressIndicator(),
                                    )
                                  ],
                                )
                              : (snapshot.data!.docs.isEmpty)
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Center(
                                          child: Text('No Active Chats Found.'),
                                        )
                                      ],
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: switch (value.filterQuery) {
                                        ('read') => snapshot.data!.docs
                                            .where(
                                              (element) =>
                                                  element.data()[
                                                              'perUserUnreadCount']
                                                          [userId] ==
                                                      null ||
                                                  element.data()[
                                                              'perUserUnreadCount']
                                                          [userId] ==
                                                      0,
                                            )
                                            .toList()
                                            .length,
                                        ('unread') => snapshot.data!.docs
                                            .where(
                                              (element) =>
                                                  element.data()[
                                                              'perUserUnreadCount']
                                                          [userId] !=
                                                      null &&
                                                  element.data()[
                                                              'perUserUnreadCount']
                                                          [userId] >
                                                      0,
                                            )
                                            .toList()
                                            .length,
                                        String() => snapshot.data!.docs.length,
                                      },
                                      itemBuilder: (context, index) {
                                        if (!snapshot.hasData ||
                                            switch (value.filterQuery) {
                                                  ('read') => snapshot
                                                      .data!.docs
                                                      .where(
                                                        (element) =>
                                                            element.data()[
                                                                        'perUserUnreadCount']
                                                                    [userId] ==
                                                                null ||
                                                            element.data()[
                                                                        'perUserUnreadCount']
                                                                    [userId] ==
                                                                0,
                                                      )
                                                      .toList()
                                                      .length,
                                                  ('unread') => snapshot
                                                      .data!.docs
                                                      .where(
                                                        (element) =>
                                                            element.data()[
                                                                        'perUserUnreadCount']
                                                                    [userId] !=
                                                                null &&
                                                            element.data()[
                                                                        'perUserUnreadCount']
                                                                    [userId] >
                                                                0,
                                                      )
                                                      .toList()
                                                      .length,
                                                  String() =>
                                                    snapshot.data!.docs.length,
                                                } ==
                                                0) {
                                          return Column(
                                            children: [
                                              Center(
                                                child: Text(
                                                    'No Active Chats Found.'),
                                              )
                                            ],
                                          );
                                        }

                                        return StreamBuilder(
                                            stream: FirebaseFirestore.instance
                                                .collection('chats')
                                                .doc(
                                                    switch (value.filterQuery) {
                                                  ('read') => snapshot
                                                      .data!.docs
                                                      .where(
                                                        (element) =>
                                                            element.data()[
                                                                        'perUserUnreadCount']
                                                                    [userId] ==
                                                                null ||
                                                            element.data()[
                                                                        'perUserUnreadCount']
                                                                    [userId] ==
                                                                0,
                                                      )
                                                      .toList(),
                                                  ('unread') => snapshot
                                                      .data!.docs
                                                      .where(
                                                        (element) =>
                                                            element.data()[
                                                                        'perUserUnreadCount']
                                                                    [userId] !=
                                                                null &&
                                                            element.data()[
                                                                        'perUserUnreadCount']
                                                                    [userId] >
                                                                0,
                                                      )
                                                      .toList(),
                                                  String() =>
                                                    snapshot.data!.docs,
                                                }[index]
                                                        .id)
                                                .snapshots(),
                                            builder: (context, chat) {
                                              if (!chat.hasData ||
                                                  !chat.data!.exists) {
                                                return const SizedBox();
                                              }
                                              final chatRoom = chat.data!.data()
                                                  as Map<String, dynamic>;
                                              final participants =
                                                  List<String>.from(
                                                      chatRoom['participants']);
                                              final receiverId =
                                                  participants.firstWhere(
                                                      (id) => id != userId);
                                              return (!snapshot.hasData)
                                                  ? Column(
                                                      children: [
                                                        Center(
                                                          child:
                                                              CircularProgressIndicator(),
                                                        )
                                                      ],
                                                    )
                                                  : FutureBuilder(
                                                      future: FirebaseFirestore
                                                          .instance
                                                          .collection('users')
                                                          .doc(receiverId)
                                                          .get(),
                                                      builder: (context,
                                                          userSnapshot) {
                                                        if (!userSnapshot
                                                            .hasData) {
                                                          return Column(
                                                            children: [
                                                              Center(
                                                                child:
                                                                    CircularProgressIndicator(),
                                                              )
                                                            ],
                                                          );
                                                        } else {
                                                          final chatId = value
                                                              .generateChatId(
                                                                  userId,
                                                                  userSnapshot
                                                                      .data!
                                                                      .id);
                                                          var countMap = chatRoom[
                                                                      'perUserUnreadCount']
                                                                  as Map<String,
                                                                      dynamic>? ??
                                                              {};
                                                          Map<String, int>
                                                              parsedCount =
                                                              countMap.map((key,
                                                                      value) =>
                                                                  MapEntry(
                                                                      key,
                                                                      value is int
                                                                          ? value
                                                                          : 0));
                                                          return (!snapshot
                                                                  .hasData)
                                                              ? Column(
                                                                  children: [
                                                                    Center(
                                                                      child:
                                                                          CircularProgressIndicator(),
                                                                    )
                                                                  ],
                                                                )
                                                              : GestureDetector(
                                                                  onTap: () {
                                                                    value.markMessagesAsRead(
                                                                        chatId,
                                                                        userId);
                                                                    Navigator.push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                          builder: (_) =>
                                                                              ChatScreen(
                                                                            chatId:
                                                                                chatId,
                                                                            senderId:
                                                                                userId,
                                                                            receiverId:
                                                                                userSnapshot.data!.id,
                                                                            receiverName:
                                                                                userSnapshot.data!.data()!['name'],
                                                                            receiverAvatar:
                                                                                userSnapshot.data!.data()!['image'],
                                                                          ),
                                                                        ));
                                                                  },
                                                                  child: buildChatItem(
                                                                      chatId,
                                                                      context,
                                                                      userSnapshot.data!.data()!['name'],
                                                                      parsedCount[userId] ?? 0,
                                                                      chatRoom['lastMessage'],
                                                                      formatChatTimestamp(((chatRoom['lastMessageTime'] is Timestamp)
                                                                              ? chatRoom['lastMessageTime']
                                                                              : (chatRoom['lastMessageTime'] is int)
                                                                                  ? Timestamp.fromMillisecondsSinceEpoch(chatRoom['lastMessageTime'])
                                                                                  : Timestamp.now())
                                                                          .toDate()),
                                                                      userSnapshot.data!.data()!['image'],
                                                                      value),
                                                                );
                                                        }
                                                      });
                                            });
                                      }),
                        ),
                  SizedBox(height: responsiveSize(50.0)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildChatUserItem(
    BuildContext context,
    String name,
    String lastMessage,
    String lastMessageTime,
    String image,
    ChatProvider chatProvider,
  ) {
    // Format time
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(responsiveSize(8.0)),
      ),
      padding: EdgeInsets.all(responsiveSize(8.0)),
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: CachedNetworkImage(
              imageUrl: image,
              height: 60,
              width: 60,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) => Container(
                height: 60,
                width: 60,
                color: Color(0xffEAF7FB),
                child: Icon(
                  Icons.person,
                  size: 30,
                  color: AppColors.primary,
                ),
              ),
              placeholder: (context, url) => Center(
                child: Padding(
                    padding: EdgeInsets.all(8),
                    child: CircularProgressIndicator()),
              ),
            ),
          ),
          SizedBox(width: responsiveSize(16.0)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: responsiveSize(19.0),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      lastMessageTime,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: responsiveSize(14.0),
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        lastMessage,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: responsiveSize(15.0),
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildChatItem(
    String chatID,
    BuildContext context,
    String name,
    int unreadMessageCount,
    String lastMessage,
    String lastMessageTime,
    String image,
    ChatProvider chatProvider,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }

    return Slidable(
      startActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          CustomSlidableAction(
            onPressed: (_) {},
            backgroundColor: const Color(0XFF3BB900),
            foregroundColor: Colors.white,
            child: Image.asset(
              AppAssets.archive,
              height: 25.h,
              width: 25.w,
            ),
          ),
        ],
      ),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          CustomSlidableAction(
            onPressed: (context) async {
              bool? confirmDelete = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 10.h, horizontal: 10.w),
                        backgroundColor: AppColors.white,
                        content: SizedBox(
                          height: 250.h,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(height: 30.h, width: 30.w),
                                  Image.asset(AppAssets.iconDeleteCircle,
                                      height: 100.w, width: 100.w),
                                  InkWell(
                                      onTap: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: Image.asset(AppAssets.iconClear,
                                          height: 35.w,
                                          width: 35.w,
                                          fit: BoxFit.fill)),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              BahamasTextWidget(
                                text: "Are you sure?",
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackBlue,
                              ),
                              BahamasTextWidget(
                                text:
                                    "Are you sure you want to clear this conversation?",
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.grey,
                              ),
                              SizedBox(height: 15.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 45.w),
                                child: BahamasButton(
                                  height: 40.h,
                                  textStyle: GoogleFonts.montserrat(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.white),
                                  radius: BorderRadius.circular(50.r),
                                  onTap: () {
                                    chatProvider.deleteChat(chatID);
                                    Navigator.of(context).pop();
                                    log("confirm Delete thread");
                                  },
                                  buttonText: 'Yes, Confirm',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ));

              if (confirmDelete == true) {}
            },
            backgroundColor: const Color(0xFFFE4A49),
            foregroundColor: Colors.white,
            child: Image.asset(
              AppAssets.delete,
              height: 25.h,
              width: 25.w,
            ),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          color: unreadMessageCount > 0 ? AppColors.lightBlue : Colors.white,
          borderRadius: BorderRadius.circular(responsiveSize(8.0)),
        ),
        padding: EdgeInsets.all(responsiveSize(8.0)),
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: CachedNetworkImage(
                imageUrl: image,
                height: 60,
                width: 60,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => Container(
                  height: 60,
                  width: 60,
                  color: Color(0xffEAF7FB),
                  child: Icon(
                    Icons.person,
                    size: 30,
                    color: AppColors.primary,
                  ),
                ),
                placeholder: (context, url) => Center(
                  child: Padding(
                      padding: EdgeInsets.all(8),
                      child: CircularProgressIndicator()),
                ),
              ),
            ),
            SizedBox(width: responsiveSize(16.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: responsiveSize(19.0),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        lastMessageTime,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: responsiveSize(14.0),
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          lastMessage,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: responsiveSize(15.0),
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                      if (unreadMessageCount > 0)
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                "$unreadMessageCount",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
