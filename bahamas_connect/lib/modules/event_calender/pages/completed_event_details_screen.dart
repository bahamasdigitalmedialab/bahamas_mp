import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/event_calender/provider/event_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/utils.dart';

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
      eventProvider.fetchEventDetail(widget.eventId);
      eventProvider.fetchAttendeeList(widget.eventId);
    });
  }

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final eventProvider = Provider.of<EventProvider>(context, listen: false);
  //
  //     // messageProvider.fetchUsers();
  //     log("this is selected event id ==> ${widget.eventId}");
  //   });
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "General Event Details"),
      body: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          final eventDetail = eventProvider.eventDetailModel?.data?.event;
          final attendeeList = eventProvider.attendeeList?.data?.list?.docs;
          final feedbackDetail =
              eventProvider.eventDetailModel?.data?.feedbackSummary;
          log("this is attendeeList length ==> ${eventProvider.attendeeList?.data?.list}");
          return eventProvider.isLoading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : eventDetail != null
                  ? ListView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImage(
                                        placeholder: (context, url) => Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            Center(
                                          child: Icon(Icons.error),
                                        ),
                                        imageUrl:
                                            eventDetail.image?.isNotEmpty ??
                                                    true
                                                ? eventDetail.image?.first ?? ""
                                                : "",
                                        height: 170,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      )),
                                 eventDetail.category == null ? SizedBox.shrink():
                                 Positioned(
                                    top: 10,
                                    left: 10,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppColors.green,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: BahamasTextWidget(
                                        textAlign: TextAlign.left,
                                        text: eventDetail.category,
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
                                          eventDetail.image?.length ?? 0,
                                          (index) => Container(
                                            margin: EdgeInsets.only(right: 5),
                                            width: 47,
                                            height: 47,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              border: Border.all(
                                                  color: AppColors.white,
                                                  width: 1),
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              child: Image.network(
                                                eventDetail.image?[index] ?? '',
                                                width: 47,
                                                height: 47,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Positioned(
                                  //   bottom: 5,
                                  //   child: Padding(
                                  //     padding: const EdgeInsets.symmetric(
                                  //         horizontal: 12, vertical: 8),
                                  //       child: Row(
                                  //       children: List.generate(
                                  //         6,
                                  //             (index) => Container(
                                  //           margin: EdgeInsets.only(right: 5),
                                  //           width: 47,
                                  //           height: 47,
                                  //           decoration: BoxDecoration(
                                  //             borderRadius: BorderRadius.circular(5),
                                  //             border: Border.all(
                                  //                 color: AppColors.white, width: 1),
                                  //           ),
                                  //           child: ClipRRect(
                                  //             borderRadius: BorderRadius.circular(5),
                                  //             child: Image.asset(
                                  //               AppAssets.banner1,
                                  //               width: 47,
                                  //               height: 47,
                                  //               fit: BoxFit.cover,
                                  //             ),
                                  //           ),
                                  //         ),
                                  //       ),
                                  //     ),
                                  //   ),
                                  // )
                                ],
                              ),
                              hSizedBox,
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 6),
                                        BahamasTextWidget(
                                          textAlign: TextAlign.left,
                                          text: eventDetail.title,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                        SizedBox(height: 2),
                                        Row(
                                          children: [
                                            Icon(Icons.location_on_outlined,
                                                size: 19,
                                                color: AppColors.grey),
                                            SizedBox(width: 4),
                                            Expanded(
                                              child: BahamasTextWidget(
                                                textAlign: TextAlign.left,
                                                text:
                                                    eventDetail.venue ?? "N/a",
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
                                  GestureDetector(
                                    onTap: () {
                                      log("this is lat and long ${eventDetail.latitude} and ${eventDetail.latitude}");
                                      if(eventDetail.latitude == null && eventDetail.latitude == null){
                                        Utils.toastMessage("Cordinates Not Found");
                                      }
                                      else{
                                        eventProvider.openMapLocation(eventDetail.latitude, eventDetail.latitude);
                                      }
                                    },
                                    // onTap: () => eventProvider.openMapLocation(
                                    //     eventDetail.latitude ?? 11.11,
                                    //     eventDetail.longitude ?? 12.33),
                                    child: Image.asset(
                                      AppAssets.gpsIcon,
                                      height: 55,
                                      width: 55,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 6),
                              BahamasTextWidget(
                                textAlign: TextAlign.left,
                                text: eventDetail.description ?? "N/a",
                                fontSize: 12,
                                color: AppColors.grey,
                              ),
                              hSizedBox1,
                              Divider(
                                color: AppColors.divider,
                              ),
                              if(attendeeList?.isNotEmpty ?? false)
                              Column(crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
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
                                    child: attendeeList?.isEmpty ?? true
                                        ? Center(
                                            child:
                                                Text("No Attendees For This Event"),
                                          )
                                        : ListView.builder(
                                            shrinkWrap: true,
                                            itemCount: attendeeList?.length ?? 0,
                                            itemBuilder: (context, index) {
                                              final attendeeData =
                                                  attendeeList?[index];
                                              return attendeesWidget(
                                                  attendeeData?.name,
                                                  attendeeData?.profile,
                                                  attendeeData?.email);
                                            },
                                          ),
                                  ),
                                ],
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
                                onTap: () {

                                  eventProvider
                                      .fetchAndExportRSVP(widget.eventId);
                                },
                                prefixIcon: eventProvider.buttonLoading
                                    ? Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : Icon(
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
                                  children: feedbackDetail!
                                      .map(
                                        (e) => e.type != "text"
                                            ? questionBlock(e.question ?? '', [
                                                ListView.builder(
                                                  shrinkWrap: true,
                                                  physics:
                                                      NeverScrollableScrollPhysics(),
                                                  itemCount: e.percentages?.keys
                                                          .length ??
                                                      0,
                                                  itemBuilder:
                                                      (context, index) {
                                                    final percentage =
                                                        double.parse(e
                                                                .percentages!
                                                                .values
                                                                .toList()[index]
                                                                .toString()) /
                                                            100;
                                                    return progressRow(
                                                        e.percentages!.keys
                                                            .toList()[index],
                                                        percentage);
                                                  },
                                                )
                                              ])
                                            : SizedBox.shrink(),
                                      )
                                      .toList(),
                                ),
                              ),
                              // Container(
                              //   padding: const EdgeInsets.all(16),
                              //   decoration: BoxDecoration(
                              //     color: AppColors.white,
                              //     borderRadius: BorderRadius.circular(12),
                              //     boxShadow: [
                              //       BoxShadow(
                              //         color: AppColors.shadow,
                              //         blurRadius: 5,
                              //         offset: Offset(0, 2),
                              //       ),
                              //     ],
                              //   ),
                              //   child: Column(
                              //     children: [
                              //       questionBlock(
                              //         "1. How Would You Rate The Event Overall?",
                              //         [
                              //           progressRow("Excellent", 0.5),
                              //           progressRow("Good", 0.3),
                              //           progressRow("Average", 0.15),
                              //           progressRow("Poor", 0.05),
                              //         ],
                              //       ),
                              //       SizedBox(height: 20),
                              //       questionBlock(
                              //         "2. What aspects of event did you find the most",
                              //         [
                              //           progressRow("Speaker Presentations", 0.5),
                              //           progressRow("Networking Opportunities", 0.3),
                              //           progressRow("Venue & Attangements", 0.15),
                              //           progressRow("Other (Text Box)", 0.05),
                              //         ],
                              //       ),
                              //       SizedBox(height: 20),
                              //       questionBlock(
                              //         "3. What aspects of event did you find the most",
                              //         [
                              //           progressRow("Speaker Presentations", 0.5),
                              //           progressRow("Networking Opportunities", 0.5),
                              //           progressRow("Venue & Attangements", 0.15),
                              //           progressRow("Other (Text Box)", 0.05),
                              //         ],
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              hSizedBox2,
                              BahamasButton(
                                height: 55,
                                buttonColor: AppColors.transparent,
                                radius: BorderRadius.circular(10),
                                fontWeight: FontWeight.w700,
                                textSize: 16,
                                borderColor: AppColors.blackBlue,
                                width: MediaQuery.of(context).size.width,
                                onTap: () {
                                  eventProvider.getFeedbackListAndExportToExcel(
                                      widget.eventId);
                                },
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
                    )
                  : Center(
                      child: Text("Event Data Not Found"),
                    );
        },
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
        hSizedBox2,
      ],
    );
  }

  Widget progressRow(String label, double percentage) {
    return Container(
      margin: EdgeInsets.only(bottom: 5),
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
          SizedBox(height: 8),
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

  Widget attendeesWidget(String? name, String? imageUrl, String? role) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: CachedNetworkImage(
          imageUrl: imageUrl ?? '',
          height: 45,
          width: 45,
          fit: BoxFit.cover,
          errorWidget: (context, url, error) => Container(
            height: 45,
            width: 45,
            color: Color(0xffEAF7FB),
            child: Icon(
              Icons.person,
              size: 25,
              color: AppColors.primary,
            ),
          ),
          placeholder: (context, url) => Center(
            child: Padding(
                padding: EdgeInsets.all(8), child: CircularProgressIndicator()),
          ),
        ),
      ),
      title: Row(
        children: [
          BahamasTextWidget(
            text: name,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      subtitle: Row(
        children: [
          BahamasTextWidget(
            text: role,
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
