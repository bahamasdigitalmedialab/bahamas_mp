import 'dart:developer';

import 'package:bahamas_connect/modules/massage/models/chat_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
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
import '../models/ChatListItem_model.dart';
import '../provider/chat_provider.dart';
import 'chat_screen.dart';
import '../../../core/services/local/local_config.dart';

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
                  'Massages',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                // Your Actions (user avatar)
                Consumer<ProfileProvider>(
                  builder: (context, value, child) {
                    final profile =  value.profile?.data;
                    return CircleAvatar(
                      radius: responsiveSize(20),
                      // backgroundImage: CachedNetworkImageProvider(profile.profileImage
                      //
                      // ),
                      child: Stack(
                        children: [
                          Align(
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
                          Center(child: ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                            child: CachedNetworkImage(imageUrl:profile?.image ?? '' ,
                              placeholder: (context, url) =>  Center(child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircularProgressIndicator(),
                              ),),
                              errorWidget: (context, url, error) => Image.asset(AppAssets.userIcon),

                            ),
                          ),)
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
                                  suffixIcon: value
                                          .searchController.text.isEmpty
                                      ? SizedBox()
                                      : InkWell(
                                          onTap: () {
                                            value.clearSearchQuery;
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
                        child: Padding(
                          padding: EdgeInsets.only(right: responsiveSize(8.0)),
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
                  StreamBuilder<List<ChatListItem>>(
                    stream: chatProvider.getRealTimeChatList(userId!),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final items = snapshot.data!;

                        return ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            final item = items[index];
                            final chatId = chatProvider.generateChatId(
                                userId, item.userId);
                            return GestureDetector(
                                onTap: () {
                                  chatProvider.markMessagesAsRead(
                                      chatId, userId);
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => ChatScreen(
                                          chatId: chatId,
                                          senderId: userId,
                                          receiverId: item.userId,
                                          receiverName: item.name,
                                          receiverAvatar: item.image,
                                        ),
                                      ));
                                },
                                child: buildGroupChatItem(
                                    chatId ,context, item, index, chatProvider));
                            // ListTile(
                            //   leading: CircleAvatar(
                            //     backgroundImage: NetworkImage(item.image),
                            //     radius: 30,
                            //   ),
                            //   title: Text(item.name),
                            //   subtitle:
                            //       Text(item.lastMessage ?? "No messages yet"),
                            //   trailing: Column(
                            //     mainAxisAlignment: MainAxisAlignment.center,
                            //     crossAxisAlignment: CrossAxisAlignment.end,
                            //     children: [
                            //       Text(
                            //         formatChatTimestamp(item.lastMessageTime),
                            //         style: TextStyle(
                            //           fontSize: 12.0,
                            //           color: Colors.grey,
                            //         ),
                            //       ),
                            //       if (item.currentUserUnreadCount > 0)
                            //         Container(
                            //           width: 25.w,
                            //           height: 25.h,
                            //           padding: EdgeInsets.symmetric(
                            //             horizontal: responsiveSize(8),
                            //             vertical: responsiveSize(2),
                            //           ),
                            //           decoration: BoxDecoration(
                            //             color: Colors.orange,
                            //             borderRadius: BorderRadius.circular(
                            //                 responsiveSize(55)),
                            //           ),
                            //           constraints:
                            //               const BoxConstraints(minWidth: 20),
                            //           child: Center(
                            //             child: Text(
                            //               "${item.currentUserUnreadCount}",
                            //               style: const TextStyle(
                            //                 color: Colors.white,
                            //                 fontSize: 12.0,
                            //               ),
                            //             ),
                            //           ),
                            //         ),

                            //       // Chip(label: Text("${item.currentUserUnreadCount}")),
                            //     ],
                            //   ),
                            //   onTap: () {
                            //     chatProvider.markMessagesAsRead(chatId, userId);
                            //     Navigator.push(
                            //         context,
                            //         MaterialPageRoute(
                            //           builder: (_) => ChatScreen(
                            //             chatId: chatId,
                            //             senderId: userId,
                            //             receiverId: item.userId,
                            //             receiverName: item.name,
                            //             receiverAvatar: item.image,
                            //           ),
                            //         ));
                            //   },
                            // );
                          },
                        );
                      } else if (snapshot.hasError) {
                        return Text("Error: ${snapshot.error}");
                      } else {
                        return SizedBox(
                            height: MediaQuery.of(context).size.height * 0.8,
                            child: Center(child: CircularProgressIndicator()));
                      }
                    },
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

  Widget buildGroupChatItem(
      String chatID,
    BuildContext context,
    ChatListItem item, // Make sure you're passing ChatListItem
    int index,
    ChatProvider chatProvider,
  ) {
    // Format time
    String formattedTime = formatChatTimestamp(item.lastMessageTime);
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }

    return Slidable(
      // Slide from left to right
      startActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          CustomSlidableAction(
            onPressed: (_) {
              // final chatId = chatProvider.generateChatId(widge, item.userId);
              // await chatProvider.archiveChat(chatId, userId);
            },
            backgroundColor: const Color(0XFF3BB900),
            foregroundColor: Colors.white,
            child: Image.asset(
              AppAssets.archive,
              height: 25.h,
              width: 25.w,
            ),
            // label: 'Archive',
          ),
        ],
      ),

      // Slide from right to left
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          CustomSlidableAction(
            onPressed: (context) async {
              bool? confirmDelete = await showDialog<bool>(
                context: context,
                builder: (context) =>  AlertDialog(
                  contentPadding: EdgeInsets.symmetric(
                      vertical: 10.h,
                      horizontal: 10.w),
                  backgroundColor:
                  AppColors.white,
                  content:
                  SizedBox(
                    height:
                    250.h,
                    child:
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(height: 30.h, width: 30.w),
                            Image.asset(AppAssets.iconDeleteCircle, height: 100.w, width: 100.w),
                            InkWell(
                                onTap: () {
                                  Navigator.of(context).pop();
                                },
                                child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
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
                          text: "Are you sure you want to Delete this Thread?",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.grey,
                        ),
                        SizedBox(height: 15.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 45.w),
                          child: BahamasButton(
                            height: 40.h,
                            textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                            radius: BorderRadius.circular(50.r),
                            onTap: () {
                              // Navigator.of(context).pop();
                              chatProvider.deleteChat(chatID);
                              Navigator.of(
                                  context)
                                  .pop();
                              log("confirm Delete thread");
                            },
                            buttonText: 'Yes, Confirm',
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              );

              if (confirmDelete == true) {
                // Call your delete function here
                // chatProvider.deleteChat(item.userId);
              }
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

      // Main chat item UI
      child: Container(
        decoration: BoxDecoration(
          color: item.currentUserUnreadCount > 0
              ? AppColors.lightBlue
              : Colors.white,
          borderRadius: BorderRadius.circular(responsiveSize(8.0)),
        ),
        padding: EdgeInsets.all(responsiveSize(8.0)),
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: CachedNetworkImageProvider(
                item.image,
                errorListener: (p0) {},
              ),
              radius: responsiveSize(30),
            ),
            SizedBox(width: responsiveSize(16.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        item.name,
                        style: TextStyle(
                          fontSize: responsiveSize(19.0),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        formattedTime,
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
                          item.lastMessage ?? "No messages yet",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: responsiveSize(15.0),
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                      if (item.currentUserUnreadCount > 0)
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
                                "${item.currentUserUnreadCount}",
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
