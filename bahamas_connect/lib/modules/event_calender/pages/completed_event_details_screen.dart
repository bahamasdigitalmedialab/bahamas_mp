import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/event_calender/provider/event_provider.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';


class CompletedEventDetailsScreen extends StatefulWidget {
  final String eventId;
  const CompletedEventDetailsScreen({super.key, required this.eventId});

  @override
  State<CompletedEventDetailsScreen> createState() =>
      _CompletedEventDetailsScreenState();
}

class _CompletedEventDetailsScreenState
    extends State<CompletedEventDetailsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final eventProvider = Provider.of<EventProvider>(context, listen: false);
      // messageProvider.fetchUsers();
      log("this is selected event id ==> ${widget.eventId}");
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "General Event Details"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        AppAssets.banner1,
                        height: 170,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: BahamasTextWidget(
                          textAlign: TextAlign.left,
                          text: 'General Event',
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 5,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        child: Row(
                          children: List.generate(
                            6,
                            (index) => Container(
                              margin: EdgeInsets.only(right: 5),
                              width: 47,
                              height: 47,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                    color: AppColors.white, width: 1),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(5),
                                child: Image.asset(
                                  AppAssets.banner1,
                                  width: 47,
                                  height: 47,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                hSizedBox,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 6),
                          BahamasTextWidget(
                            textAlign: TextAlign.left,
                            text: "Event name",
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined,
                                  size: 19, color: AppColors.grey),
                              SizedBox(width: 4),
                              Expanded(
                                child: BahamasTextWidget(
                                  textAlign: TextAlign.left,
                                  text: "6391 Elgin St. Celina, Delaware 10299",
                                  fontSize: 12,
                                  color: AppColors.blackBlue,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Image.asset(
                      AppAssets.gpsIcon,
                      height: 55,
                      width: 55,
                    ),
                  ],
                ),
                SizedBox(height: 6),
                BahamasTextWidget(
                  textAlign: TextAlign.left,
                  text:
                      "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus",
                  fontSize: 12,
                  color: AppColors.grey,
                ),
                hSizedBox1,
                Divider(
                  color: AppColors.divider,
                ),
                hSizedBox1,
                BahamasTextWidget(
                  textAlign: TextAlign.left,
                  text: "Attendees ",
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                hSizedBox1,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      attendeesWidget(),
                      attendeesWidget(),
                      attendeesWidget(),
                      attendeesWidget(),
                    ],
                  ),
                ),
                hSizedBox2,
                BahamasButton(
                  height: 55,
                  buttonColor: AppColors.transparent,
                  radius: BorderRadius.circular(10),
                  fontWeight: FontWeight.w700,
                  textSize: 16,
                  borderColor: AppColors.blackBlue,
                  width: MediaQuery.of(context).size.width,
                  onTap: () {},
                  prefixIcon: Icon(
                    Icons.file_download_outlined,
                    color: AppColors.blackBlue,
                  ),
                  textColor: AppColors.blackBlue,
                  buttonText: "Download RSVP List",
                ),
                hSizedBox1,
                Divider(
                  color: AppColors.divider,
                ),
                hSizedBox1,
                BahamasTextWidget(
                  textAlign: TextAlign.left,
                  text: "Feedbacks ",
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                hSizedBox1,
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      questionBlock(
                        "1. How Would You Rate The Event Overall?",
                        [
                          progressRow("Excellent", 0.5),
                          progressRow("Good", 0.3),
                          progressRow("Average", 0.15),
                          progressRow("Poor", 0.05),
                        ],
                      ),
                      SizedBox(height: 20),
                      questionBlock(
                        "2. What aspects of event did you find the most",
                        [
                          progressRow("Speaker Presentations", 0.5),
                          progressRow("Networking Opportunities", 0.3),
                          progressRow("Venue & Attangements", 0.15),
                          progressRow("Other (Text Box)", 0.05),
                        ],
                      ),
                      SizedBox(height: 20),
                      questionBlock(
                        "3. What aspects of event did you find the most",
                        [
                          progressRow("Speaker Presentations", 0.5),
                          progressRow("Networking Opportunities", 0.5),
                          progressRow("Venue & Attangements", 0.15),
                          progressRow("Other (Text Box)", 0.05),
                        ],
                      ),
                    ],
                  ),
                ),
                hSizedBox2,
                BahamasButton(
                  height: 55,
                  buttonColor: AppColors.transparent,
                  radius: BorderRadius.circular(10),
                  fontWeight: FontWeight.w700,
                  textSize: 16,
                  borderColor: AppColors.blackBlue,
                  width: MediaQuery.of(context).size.width,
                  onTap: () {},
                  prefixIcon: Icon(
                    Icons.file_download_outlined,
                    color: AppColors.blackBlue,
                  ),
                  textColor: AppColors.blackBlue,
                  buttonText: "Download Feedback",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget questionBlock(String question, List<Widget> progressItems) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BahamasTextWidget(
          textAlign: TextAlign.left,
          text: question,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
        hSizedBox1,
        ...progressItems,
      ],
    );
  }

  Widget progressRow(String label, double percentage) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BahamasTextWidget(
                textAlign: TextAlign.left,
                text: label,
                fontWeight: FontWeight.w600,
                fontSize: 12,
                color: AppColors.grey,
              ),
              BahamasTextWidget(
                text: "${(percentage * 100).toInt()}%",
                fontWeight: FontWeight.w500,
                fontSize: 10,
              ),
            ],
          ),
          SizedBox(height: 4),
          LinearProgressIndicator(
            value: percentage,
            borderRadius: BorderRadius.circular(100),
            minHeight: 6,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.secondary),
          ),
        ],
      ),
    );
  }

  Widget attendeesWidget() {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image.network(
          "",
          height: 45,
          width: 45,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              height: 45,
              width: 45,
              AppAssets.user1,
              fit: BoxFit.cover,
            );
          },
        ),
      ),
      title: Row(
        children: [
          BahamasTextWidget(
            text: "Esther Howard",
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      subtitle: Row(
        children: [
          BahamasTextWidget(
            text: "Parliament Manager",
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.grey,
          ),
        ],
      ),
      trailing: Icon(
        Icons.check_circle,
        color: AppColors.secondary,
      ),
    );
  }
}
