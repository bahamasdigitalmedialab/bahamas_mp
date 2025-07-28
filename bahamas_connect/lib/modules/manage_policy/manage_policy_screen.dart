import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/manage_policy/provider/policy_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/utils/utils.dart';

class ManagePolicyScreen extends StatefulWidget {
  const ManagePolicyScreen({super.key});

  @override
  State<ManagePolicyScreen> createState() => _ManagePolicyScreenState();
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

// Future<void> _downloadImage(BuildContext context, String imageUrl) async {
//   // Request storage permission
//   final dir = await getApplicationDocumentsDirectory();
//   final status = await Utils.requestStoragePermission();
//
//   if (status.isGranted) {
//     // Permission granted - proceed with download
//     final taskId = await FlutterDownloader.enqueue(
//       url: imageUrl,
//       headers: {},
//       savedDir: dir.path, // default download folder
//       showNotification: true,
//       openFileFromNotification: true,
//     );
//
//     if (taskId != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Downloaded")),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Failed to start download")),
//       );
//     }
//   } else if (status.isDenied) {
//     // User denied permission
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Storage permission denied")),
//     );
//   } else if (status.isPermanentlyDenied) {
//     // Open app settings
//     openAppSettings();
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Please grant storage permission from settings")),
//     );
//   }
// }
class _ManagePolicyScreenState extends State<ManagePolicyScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        final policyProvider =
            Provider.of<PolicyProvider>(context, listen: false);
        policyProvider.fetchPolicyList();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
          title: "Manage Policy",
          actions: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 15..w, vertical: 30.h),
                      backgroundColor: AppColors.white,
                      content: SizedBox(
                        height: 210.h,
                        child: Consumer<PolicyProvider>(
                          builder: (BuildContext context, controller,
                              Widget? child) {
                            return Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    controller.updateQueType("Archived");
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    height: 55.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                        color:
                                            controller.isSingleQue == "Archived"
                                                ? AppColors.primary
                                                : AppColors.white,
                                        border: Border.all(
                                            color: AppColors.greyD0D0)),
                                    child: Center(
                                      child: BahamasTextWidget(
                                          text: "Archived",
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w700,
                                          color: controller.isSingleQue ==
                                                  "Archived"
                                              ? AppColors.white
                                              : AppColors.blackBlue),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20.h),
                                InkWell(
                                  onTap: () {
                                    controller.updateQueType("Published");
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    height: 55.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                        color: controller.isSingleQue ==
                                                "Published"
                                            ? AppColors.primary
                                            : AppColors.white,
                                        border: Border.all(
                                            color: AppColors.greyD0D0)),
                                    child: Center(
                                      child: BahamasTextWidget(
                                          text: "Published",
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w700,
                                          color: controller.isSingleQue ==
                                                  "Published"
                                              ? AppColors.white
                                              : AppColors.blackBlue),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20.h),
                                InkWell(
                                  onTap: () {
                                    controller.updateQueType("All");
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    height: 55.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                        color: controller.isSingleQue == "All"
                                            ? AppColors.primary
                                            : AppColors.white,
                                        border: Border.all(
                                            color: AppColors.greyD0D0)),
                                    child: Center(
                                      child: BahamasTextWidget(
                                          text: "All",
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w700,
                                          color: controller.isSingleQue == "All"
                                              ? AppColors.white
                                              : AppColors.blackBlue),
                                    ),
                                  ),
                                )
                              ],
                            );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
              child: Image.asset(
                AppAssets.iconManageFilter,
                width: 48.w,
                height: 48.w,
              ),
            ),
          )),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
          padding: EdgeInsets.only(left: 60.w, right: 60.w, bottom: 40.h),
          child: InkWell(
            onTap: () async {
              await Navigator.pushNamed(
                context,
                AppRoutes.addNewPolicyScreen,
              ).then(
                (value) {
                  final policyProvider =
                      Provider.of<PolicyProvider>(context, listen: false);
                  policyProvider.fetchPolicyList();
                },
              );
            },
            child: Container(
              height: 40.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50.r),
                  color: AppColors.secondary),
              child: Center(
                  child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 28, color: AppColors.white),
                  SizedBox(width: 7.w),
                  BahamasTextWidget(
                    text: "ADD NEW POLICY",
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  )
                ],
              )),
            ),
          )),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Consumer<PolicyProvider>(
          builder: (context, policyProvider, child) {
            final policyListData = policyProvider.filteredList;
            String getFileNameFromUrl(String url) {
              return Uri.parse(url).path.split('/').last;
            }

            return policyProvider.isLoading
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : RefreshIndicator(
                    onRefresh: () => policyProvider.fetchPolicyList(),
                    child: policyProvider.isLoading ? Center(child: CircularProgressIndicator(),):ListView(
                      children: [
                        if (policyListData.isEmpty)
                          SizedBox(
                              height: MediaQuery.of(context).size.height * 0.8,
                              child: Center(
                                child:
                                    BahamasTextWidget(text: "No Policy Found"),
                              )),
                        if (policyListData.isNotEmpty)
                          Consumer<PolicyProvider>(
                            builder: (context, policyProvider, _) {
                              return ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: policyListData.length,
                                padding: EdgeInsets.zero,
                                itemBuilder: (context, index) {
                                  final policyData = policyListData[index];
                                  return Container(
                                    padding: EdgeInsets.all(10.r),
                                    margin: EdgeInsets.only(bottom: 20.h),
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 4,
                                          offset: Offset(0, 0),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            BahamasTextWidget(
                                                text: "Privacy & Policy",
                                                color: AppColors.blackBlue,
                                                maxLines: null,
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w700),
                                            Spacer(),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 14.w,
                                                  vertical: 4.h),
                                              decoration: BoxDecoration(
                                                  color: policyData?.status ==
                                                          "Published"
                                                      ? AppColors.green
                                                      : AppColors.brown,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          28.r)),
                                              child: Center(
                                                child: BahamasTextWidget(
                                                    text: policyData?.status,
                                                    color: AppColors.white,
                                                    fontSize: 10.sp,
                                                    fontWeight:
                                                        FontWeight.w700),
                                              ),
                                            ),
                                            SizedBox(width: 10.w),
                                            PopupMenuButton(
                                              color: AppColors.white,
                                              offset: Offset(0, 40),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              onSelected: (value) {
                                                if (value == 0) {
                                                  Navigator.pushNamed(
                                                      context,
                                                      AppRoutes
                                                          .editPolicyScreen,
                                                      arguments: {
                                                        "policyId":
                                                            policyData?.id,
                                                      });
                                                } else if (value == 1) {
                                                  policyProvider.changeStatus(
                                                      policyData!.id);
                                                }
                                                // provider.readNotification();
                                                // Handle Read All
                                              },
                                              itemBuilder: (context) => [
                                                PopupMenuItem(
                                                  height: 48.h,
                                                  value: 0,
                                                  child: Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                              AppAssets
                                                                  .iconEditBg,
                                                              height: 30.w,
                                                              width: 30.w),
                                                          SizedBox(width: 8.w),
                                                          BahamasTextWidget(
                                                            text: "Edit",
                                                            fontSize: 14.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: AppColors
                                                                .black0303,
                                                          )
                                                        ],
                                                      ),
                                                      SizedBox(height: 10.h),
                                                      Container(
                                                        height: 1.h,
                                                        width: double.infinity,
                                                        color: AppColors
                                                            .lightDivider,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                PopupMenuItem(
                                                  height: 48.h,
                                                  value: 1,
                                                  child: Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                              AppAssets
                                                                  .fileIcon,
                                                              height: 30.w,
                                                              width: 30.w),
                                                          SizedBox(width: 8.w),
                                                          BahamasTextWidget(
                                                            text: policyData
                                                                        ?.status ==
                                                                    "Published"
                                                                ? "Archive"
                                                                : "Publish",
                                                            fontSize: 14.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: AppColors
                                                                .black0303,
                                                          )
                                                        ],
                                                      ),
                                                      SizedBox(height: 10.h),
                                                      Container(
                                                        height: 1.h,
                                                        width: double.infinity,
                                                        color: AppColors
                                                            .lightDivider,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ],
                                              child: Image.asset(
                                                  AppAssets.iconPopUpMenu,
                                                  height: 20.w,
                                                  width: 20.w),
                                            ),
                                            // GestureDetector(onTap: () {
                                            //
                                            //
                                            // }, child: Image.asset(AppAssets.iconPopUpMenu, width: 20.w, height: 20.h))
                                          ],
                                        ),
                                        SizedBox(height: 8.h),
                                        InkWell(
                                          onTap: () {
                                            Navigator.pushNamed(context,
                                                AppRoutes.policyDetailsScreen,
                                                arguments: {
                                                  "policyId": policyData?.id,
                                                });
                                          },
                                          child: BahamasTextWidget(
                                              text: policyData?.content,
                                              textAlign: TextAlign.start,
                                              color: AppColors.grey,
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        SizedBox(height: 8.h),
                                        Divider(
                                            color: AppColors.black
                                                .withOpacity(.1)),
                                        SizedBox(height: 8.h),
                                        Row(
                                          children: [
                                            ManageDateAndText(
                                                date: changeDateFormatNUDHA(
                                                    policyData?.effectiveDate),
                                                text: 'Effective date'),
                                            SizedBox(width: 7.w),
                                            ManageDateAndText(
                                                date: changeDateFormatUDHA(
                                                    policyData?.updatedAt),
                                                text: 'Last update'),
                                          ],
                                        ),
                                        SizedBox(height: 10.h),
                                       policyData?.attachment == null ? SizedBox.shrink(): Column(
                                         crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            BahamasTextWidget(
                                                text: "Attachment",
                                                color: AppColors.grey,
                                                fontSize: 10.sp,
                                                fontWeight: FontWeight.w600),
                                            SizedBox(height: 10.h),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 10.w, vertical: 5.h),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(5.r),
                                                  border: Border.all(
                                                      width: 1.w,
                                                      color: AppColors.greyEC)),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                      AppAssets.iconImageFile,
                                                      width: 40.w,
                                                      height: 40.w),
                                                  SizedBox(width: 10.w),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      BahamasTextWidget(
                                                          text: "Image_png",
                                                          color:
                                                              AppColors.blackBlue,
                                                          fontSize: 13.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                      BahamasTextWidget(
                                                          text: "1mb",
                                                          color:
                                                              AppColors.blackBlue,
                                                          fontSize: 13.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ],
                                                  ),
                                                  Spacer(),
                                                  GestureDetector(
                                                      onTap: () {
                                                        _showFullImage(
                                                            context,
                                                            policyData
                                                                    ?.attachment ??
                                                                "");
                                                        // Navigator.pushNamed(context, AppRoutes.policyDetailsScreen);
                                                      },
                                                      child: Image.asset(
                                                          AppAssets.iconEye,
                                                          width: 24.w,
                                                          height: 24.w)),
                                                  SizedBox(width: 10.w),
                                                  GestureDetector(
                                                      onTap: () => policyProvider
                                                          .downloadImage(
                                                              context,
                                                              // 'https://s3-noi.aces3.ai/invent-co-new/bahamas/image/file_1750928482988.jpg'),
                                                              policyData
                                                                      ?.attachment ??
                                                                  ""),
                                                      child: Image.asset(
                                                          AppAssets
                                                              .iconFileDownload,
                                                          width: 24.w,
                                                          height: 24.w)),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10.h),
                                        Row(
                                          children: [
                                            ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(35.r),
                                                child: CachedNetworkImage(
                                                  placeholder: (context, url) =>
                                                      CircularProgressIndicator(),
                                                  errorWidget: (context, url,
                                                          error) =>
                                                      Icon(Icons
                                                          .error_outline_outlined),
                                                  fit: BoxFit.cover,
                                                  width: 35.w,
                                                  height: 35.w,
                                                  imageUrl: policyData
                                                          ?.userId.image ??
                                                      "",
                                                )),
                                            // Image.asset(AppAssets.user1, fit: BoxFit.cover, width: 35.w, height: 35.w)),
                                            SizedBox(width: 10.w),
                                            BahamasTextWidget(
                                                text: policyData?.userId.name,
                                                color: AppColors.blackBlue,
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600),
                                            // Spacer(),
                                            // BahamasTextWidget(
                                            //     text: "(Transport Department)",
                                            //     color: AppColors.grey,
                                            //     fontSize: 10.sp,
                                            //     fontWeight: FontWeight.w500),
                                          ],
                                        )
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                      ],
                    ),
                  );
          },
        ),
      ),
    );
  }
}

class ManageDateAndText extends StatelessWidget {
  final String date;
  final String text;
  const ManageDateAndText({
    super.key,
    required this.date,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          color: AppColors.primaryLight,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AppAssets.iconCalender, width: 14.w, height: 14.w),
            SizedBox(width: 5.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(
                    text: date,
                    textAlign: TextAlign.start,
                    color: AppColors.grey,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w600),
                BahamasTextWidget(
                    text: text,
                    textAlign: TextAlign.start,
                    color: AppColors.grey,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w500),
              ],
            )
          ],
        ),
      ),
    );
  }
}
