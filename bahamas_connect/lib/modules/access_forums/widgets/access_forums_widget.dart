import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/modules/access_forums/provider/thread_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/bahamas_text_widget.dart';
import '../../../core/utils/app_colors.dart';
import '../provider/access_forums_provider.dart';

class AccessForumsWidget extends StatelessWidget {
  final String title;
  final dynamic image;
  final String id;
  final String? category;
  final String? commentsNumber;
  final String? threadsNumber;
  final String? newThreadsNumber;
  final String? membersNumber;
  final String? time;
  const AccessForumsWidget(
      {super.key,
      required this.title,
      this.image,
      this.category,
      required this.id,
      this.commentsNumber,
      this.time,
      this.threadsNumber,
      this.membersNumber,
      this.newThreadsNumber});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }

    final threadProvider = Provider.of<ThreadProvider>(context, listen: false);
    final accessForumProvider =
        Provider.of<AccessForumsProvider>(context, listen: false);
    return InkWell(
      onTap: () async {
        threadProvider.selectedThread = id;
        await Navigator.pushNamed(context, AppRoutes.commentListScreen,
            arguments: {"pageTitle": title}).then(
          (value) {
            accessForumProvider.fetchForum(context);
          },
        );
      },
      child: Container(
        width: w,
        margin: EdgeInsets.only(bottom: 10, top: 10),
        padding: EdgeInsets.symmetric(horizontal: 13, vertical: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundImage: CachedNetworkImageProvider(
                    image,
                    errorListener: (p0) {},
                  ),
                  radius: responsiveSize(20),
                ),
                SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BahamasTextWidget(
                        text: title,
                        fontSize: 12,
                        textAlign: TextAlign.start,
                        fontWeight: FontWeight.w700,
                      ),
                      BahamasTextWidget(
                        text: category ?? "Category",
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),

                if(newThreadsNumber != "0")
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.green,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: BahamasTextWidget(
                    text: "${newThreadsNumber ?? "5"} New threads",
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                )
              ],
            ),
            hSizedBox1,
            Row(
              children: [
                Expanded(
                    child: forumNumberWidget(
                        "No. of Members", membersNumber ?? "20")),
                wSizedBox1,
                Expanded(
                    child: forumNumberWidget(
                        "No. of Threads", threadsNumber ?? "20")),
                wSizedBox1,
                Expanded(
                    child: forumNumberWidget(
                        "No. of Comments", commentsNumber ?? "20")),
              ],
            ),
            hSizedBox1,
           if(  time != "" && time != null)
           Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BahamasTextWidget(
                  text: "Last Checked",
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
                BahamasTextWidget(
                  text: "Time ${time ?? "09: 00: 08 : AM"}",
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.grey,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget forumNumberWidget(String title, String number) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: AppColors.secondaryLight,
      ),
      child: Column(
        children: [
          BahamasTextWidget(
            text: number,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
          wSizedBox1,
          BahamasTextWidget(
            text: title,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
