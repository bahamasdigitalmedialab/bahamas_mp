import 'dart:developer';
import 'dart:io';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_bottomsheet.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/issues/provider/issue_report_provider.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_dropdown.dart';
import '../../../components/sizes_box.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_date_time_formatter.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';

class IssueDetailedScreen extends StatefulWidget {
  const IssueDetailedScreen({super.key});
  @override
  State<IssueDetailedScreen> createState() => _IssueDetailedScreenState();
}

class _IssueDetailedScreenState extends State<IssueDetailedScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final issueReportProvider =
          Provider.of<IssueReportProvider>(context, listen: false);
      final mpTeamProvider =
          Provider.of<MpTeamProvider>(context, listen: false);
      await mpTeamProvider.fetchMpTeam();

      await issueReportProvider.fetchIssueDetail();
      mpTeamProvider.filterByRole();
    });
  }

  void _showFullImage(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          padding: EdgeInsets.all(8),
          child: InteractiveViewer(
            minScale: 0.1,
            maxScale: 4.0,
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Center(child: Text("Failed to load image"));
              },
            ),
          ),
        ),
      ),
    );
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

  Future<void> _downloadImage(BuildContext context, String imageUrl) async {
    final status = await Utils.requestStoragePermission();
    if (status.isGranted) {
      try {
        final response = await http.get(Uri.parse(imageUrl));
        if (response.statusCode != 200) {
          throw Exception("Failed to load image");
        }
        final dirc = await getOrCreateDownloadSubdirectory();
        final filePath = '${dirc!.path}/${imageUrl.split('/').last}';
        print(filePath);
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        Utils.actionSnackBar(
            "File Downloaded",
            SnackBarAction(
                label: "Open",
                onPressed: () {
                  OpenFile.open(filePath);
                }),
            context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to start download")),
        );
      }
    } else if (status.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Storage permission denied")),
      );
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Please grant storage permission from settings")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    var role = sp?.getStringList(LocalConfig.roles);

    return Scaffold(
      appBar: CommonAppbar(title: "Issue Details"),
      body: Consumer<IssueReportProvider>(
        builder: (context, issueReportProvider, child) {
          final issueData = issueReportProvider.issueDetailModel?.data;
          // final String formatedDate = changeDateFormatDHA(issueReportProvider.issueDetailModel?.data.dateReported);
          return issueReportProvider.isLoading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : RefreshIndicator(
                  onRefresh: () {
                    return issueReportProvider.fetchIssueDetail();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: ListView(
                      children: [
                        hSizedBox1,
                        Container(
                          width: w,
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(blurRadius: 4, color: AppColors.shadow)
                            ],
                          ),
                          child: Column(
                            children: [
                              // Row(
                              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //   children: [
                              //     BahamasTextWidget(
                              //       text: "Issue Title",
                              //       fontWeight: FontWeight.w700,
                              //       fontSize: 14,
                              //     ),
                              //     BahamasTextWidget(
                              //       text: issueReportProvider.issueDetailModel?.data?.title??"",
                              //       fontWeight: FontWeight.w500,
                              //       color: AppColors.grey,
                              //       fontSize: 13,
                              //       overflow: TextOverflow.ellipsis,
                              //     ),
                              //   ],
                              // ),
                              // hSizedBox,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BahamasTextWidget(
                                    text: "Issue ID",
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                  BahamasTextWidget(
                                    text: issueReportProvider
                                            .issueDetailModel?.data?.titleId ??
                                        "",
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.grey,
                                    fontSize: 13,
                                  ),
                                ],
                              ),
                              hSizedBox,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BahamasTextWidget(
                                    text: "Reported On",
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                  BahamasTextWidget(
                                    text: changeDateFormatDHA(
                                            issueData?.dateReported) ??
                                        '',
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.grey,
                                    fontSize: 13,
                                  ),
                                ],
                              ),
                              hSizedBox,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BahamasTextWidget(
                                    text: "Current Stage",
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2, horizontal: 10),
                                    decoration: BoxDecoration(
                                      // color: AppColors.yellow,
                                      color: issueData?.status == "Resolved"
                                          ? Color(0xffffffff7ED954)
                                          : issueData?.status == "In Progress"
                                          ? AppColors.yellow
                                          : AppColors.yellow,
                                      borderRadius: BorderRadius.circular(28),
                                    ),
                                    child: BahamasTextWidget(
                                      text: issueReportProvider
                                              .issueDetailModel?.data?.status ??
                                          "",
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.black,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                        hSizedBox2,
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Stack(
                            children: [
                              Positioned(
                                top: 5,
                                left: 7,
                                child: Column(
                                  children: List.generate(16, (value) {
                                    return BahamasTextWidget(
                                      text: "|",
                                      fontSize: 5,
                                      fontWeight: FontWeight.w900,
                                    );
                                  }),
                                ),
                              ),
                              Column(
                                children: [
                                  issueProgressWidget(
                                      title: "Received",
                                      time: issueData?.logs?.open != null
                                          ? changeDateFormatDHA(
                                              issueData?.logs?.open ??
                                                  DateTime.now().toString())
                                          : "",
                                      status: "Received",
                                      dotColor: issueData?.logs?.open == null
                                          ? AppColors.primary
                                          : AppColors.greenLight),
                                  issueProgressWidget(
                                      title: "In Progress",
                                      time: issueData?.logs?.inProgress != null
                                          ? issueReportProvider.getTimeAgoShort(
                                              issueData?.dateReported,
                                              issueData?.logs?.inProgress)
                                          : "",
                                      status: issueData?.logs?.resolved != null
                                          ? "Processed"
                                          : issueData?.logs?.inProgress != null
                                              ? "Ongoing"
                                              : "Pending",
                                      dotColor:
                                          issueData?.logs?.inProgress != null
                                              ? AppColors.primary
                                              : AppColors.greenLight,
                                      statusColor: AppColors.greenLight),
                                  issueProgressWidget(
                                      title: "Resolved",
                                      time: issueData?.logs?.resolved != null
                                          ? issueReportProvider.getTimeAgoShort(
                                              issueData?.logs?.inProgress,
                                              issueData?.logs?.resolved)
                                          : "",
                                      status: issueData?.logs?.resolved != null
                                          ? "Resolved"
                                          : "Pending",
                                      dotColor:
                                          issueData?.logs?.resolved != null
                                              ? AppColors.primary
                                              : AppColors.greenLight,
                                      statusColor: AppColors.greenLight,
                                      height: 30),
                                ],
                              ),
                            ],
                          ),
                        ),
                        hSizedBox2,
                        Container(
                          width: w,
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(blurRadius: 4, color: AppColors.shadow)
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(100),
                                    child: Image.network(
                                      issueReportProvider.issueDetailModel?.data
                                              ?.reportedBy?.image ??
                                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrfKcVAExiUafswy8b0kYae0fDbozIXSSKzt2-2bjhwbvVd36p5MlOd8HLbAQeY-BFzcE&usqp=CAU",
                                      height: 30,
                                      width: 30,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                 
                                  wSizedBox1,
                                 if(issueData?.isAnonymous != null)
                                  BahamasTextWidget(
                                    text: issueData?.isAnonymous ? "Anonymous":issueData?.reportedBy?.name ?? "",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  )
                                ],
                              ),
                              hSizedBox1,
                              BahamasTextWidget(
                                text: "Uploaded Images",
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                              hSizedBox,
                              issueData?.attachments != null
                                  ? Column(
                                      children:
                                          issueData!.attachments!.map((image) {
                                        return uploadedImageWidget();
                                      }).toList(),
                                    )
                                  : Center(
                                      child: CircularProgressIndicator(),
                                    ),
                              hSizedBox,
                              BahamasTextWidget(
                                text: "Location",
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                              hSizedBox1,
                              BahamasTextWidget(
                                textAlign: TextAlign.left,
                                text: issueData?.location,
                                fontSize: 13,
                                color: AppColors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                              hSizedBox1,
                              BahamasTextWidget(
                                text: "Title",
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                              BahamasTextWidget(
                                textAlign: TextAlign.left,
                                text: issueData?.title ?? "",
                                fontSize: 13,
                                color: AppColors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                              hSizedBox1,
                              BahamasTextWidget(
                                text: "Description",
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                              hSizedBox1,
                              BahamasTextWidget(
                                textAlign: TextAlign.left,
                                text: issueData?.description ?? "",
                                fontSize: 13,
                                color: AppColors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                        hSizedBox2,
                        BahamasButton(
                          height: 55,
                          textSize: 16,
                          radius: BorderRadius.circular(100),
                          onTap: () {
                            log(issueData?.status ?? "");
                           role!.contains("Issue Manager") ? showBahamasBottomSheet(
                                context,
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 15),
                                  height: 240,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      if (issueData?.status == "Open")
                                        BahamasButton(
                                          height: 50,
                                          textSize: 15,
                                          radius: BorderRadius.circular(100),
                                          onTap: () {
                                            issueReportProvider
                                                .changeIssueStatus(
                                                    "In Progress");
                                            Navigator.pop(context);
                                          },
                                          buttonText: "In Progress",
                                          fontWeight: FontWeight.w700,
                                          textColor: AppColors.black,
                                          buttonColor: AppColors.yellowLight,
                                        )
                                      else if (issueData?.status ==
                                          "In Progress")
                                        BahamasButton(
                                          height: 50,
                                          textSize: 15,
                                          radius: BorderRadius.circular(100),
                                          onTap: () {
                                            // issueReportProvider.changeIssueStatus("Resolved");
                                            // Navigator.pop(context);
                                            Navigator.pushNamed(context,
                                                AppRoutes.issueUpdates);
                                          },
                                          buttonText: "Resolved",
                                          fontWeight: FontWeight.w700,
                                          textColor: AppColors.black,
                                          buttonColor: AppColors.yellowLight,
                                        )
                                      else if (issueData?.status == "Resolved")
                                        BahamasButton(
                                          height: 50,
                                          textSize: 15,
                                          radius: BorderRadius.circular(100),
                                          onTap: () {
                                            Utils.greentoastMessage(
                                                "Issue Already Resolved");
                                            // Navigator.pushNamed(context, AppRoutes.issueUpdates);
                                          },
                                          buttonText: "Issue Resolved",
                                          fontWeight: FontWeight.w700,
                                          textColor: AppColors.white,
                                          buttonColor: AppColors.green,
                                        )
                                      else BahamasButton(
                                            height: 50,
                                            textSize: 15,
                                            radius: BorderRadius.circular(100),
                                            onTap: () {
                                              // Utils.greentoastMessage(
                                              //     "Issue Already Resolved");
                                              // Navigator.pushNamed(context, AppRoutes.issueUpdates);
                                            },
                                            buttonText: "Issue Closed",
                                            fontWeight: FontWeight.w700,
                                            textColor: AppColors.white,
                                            buttonColor: AppColors.green,
                                          )

                                    ],
                                  ),
                                )) : Utils.unAuthtoastMessage();
                          },
                          buttonText: "Change Stage",
                          fontWeight: FontWeight.w700,
                          textColor: AppColors.white,
                          buttonColor: AppColors.primary,
                        ),
                        hSizedBox1,
                        BahamasButton(
                          height: 55,
                          textSize: 16,
                          radius: BorderRadius.circular(100),
                          onTap: () {
                            log("this is selected id ${issueReportProvider.selectedIssueId}");
                           role!.contains("Issue Manager") ?  showBahamasBottomSheet(context,
                                Consumer<MpTeamProvider>(
                              builder: (context, mpTeamProvider, child) {
                                return Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 15),
                                  height: 340,
                                  child: Form(
                                    key: _formKey,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          height: 10,
                                        ),
                                        BahamasTextWidget(
                                          text: "Select Team Member",
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        hSizedBox2,
                                        Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 15.w),
                                            child: CustomDropdown(
                                              hintText: "Select Member",
                                              decoration:
                                                  CustomDropdownDecoration(
                                                closedShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.4),
                                                    blurRadius: 4,
                                                    offset: Offset(0, 0),
                                                  ),
                                                ],
                                              ),
                                              items: mpTeamProvider
                                                  .filteredByRole
                                                  .map((member) => member.name)
                                                  .toList(),
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty) {
                                                  return "Please select a team member";
                                                }
                                                return null;
                                              },
                                              onChanged: (p0) {
                                                final selectedMember =
                                                    mpTeamProvider
                                                        .filteredByRole
                                                        .firstWhere((member) =>
                                                            member.name == p0);

                                                log("Selected ID: ${selectedMember.id}");
                                                log("Selected ID: ${selectedMember.name}");
                                                mpTeamProvider.assignToId =
                                                    selectedMember.id;
                                                log("Selected assign to id: ${mpTeamProvider.assignToId}");
                                              },
                                            )),
                                        hSizedBox2,

                                        issueReportProvider.isLoading
                                            ? Center(
                                                child:
                                                    CircularProgressIndicator(),
                                              )
                                            : Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: 25.0),
                                                child: BahamasButton(
                                                  height: 55,
                                                  radius:
                                                      BorderRadius.circular(98),
                                                  width: MediaQuery.of(context)
                                                      .size
                                                      .width,
                                                  onTap: () {
                                                    // log("on Assign the Issue ${mpTeamProvider.assignToId}");
                                                    if (_formKey.currentState
                                                            ?.validate() ??
                                                        false) {
                                                      if (mpTeamProvider
                                                          .assignToId
                                                          .isNotEmpty) {
                                                        issueReportProvider
                                                            .assignIssue(
                                                                mpTeamProvider
                                                                    .assignToId);
                                                      } else {
                                                        Utils.toastMessage(
                                                            "Please select a team member");
                                                      }
                                                    }
                                                    // issueReportProvider.assignIssue(mpTeamProvider.assignToId);
                                                  },
                                                  textSize: 16,
                                                  buttonText:
                                                      "Assign The Issue",
                                                ),
                                              ),
                                        // SizedBox(
                                        //   height: 40.h,
                                        // ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )) : Utils.unAuthtoastMessage();
                            // issueReportProvider.assignIssue(issueReportProvider.selectedIssueId);
                          },
                          buttonText: "Assign the Issue",
                          fontWeight: FontWeight.w700,
                          textColor: AppColors.black,
                          buttonColor: AppColors.transparent,
                        ),
                        hSizedBox1,
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }

  Widget issueProgressWidget({
    required String title,
    String? time,
    String? status,
    final double? height,
    Color? statusColor,
    Color? dotColor,
  }) {
    return SizedBox(
      height: height ?? 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 15,
                color: dotColor ?? AppColors.greyLight,
              ),
              wSizedBox1,
              BahamasTextWidget(
                text: title,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ],
          ),
          Row(
            children: [
              BahamasTextWidget(
                text: time,
                fontWeight: FontWeight.w500,
                color: AppColors.grey,
                letterSpacing: -0.2,
                fontSize: 10,
              ),
              wSizedBox1,
              Container(
                padding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                decoration: BoxDecoration(
                  color: statusColor ?? AppColors.greyLight,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: BahamasTextWidget(
                  text: status,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget uploadedImageWidget() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: AppColors.greyEC, width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Leading Icon
          Container(
            height: 40,
            width: 40,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Image.asset(AppAssets.fileIcon),
          ),

          SizedBox(width: 10),

          // Title and Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(
                  text: "image_png",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                BahamasTextWidget(
                  text: "1mb",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),

          // Trailing Icons
          Consumer<IssueReportProvider>(
            builder: (context, value, child) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    onPressed: () {
                      _showFullImage(context,
                          value.issueDetailModel!.data!.attachments!.first);
                    },
                    icon: Icon(Icons.visibility, color: AppColors.blackBlue),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    onPressed: () async {
                      _downloadImage(context,
                          value.issueDetailModel!.data!.attachments!.first);
                    },
                    icon: Icon(Icons.file_download_outlined,
                        color: AppColors.blackBlue),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
