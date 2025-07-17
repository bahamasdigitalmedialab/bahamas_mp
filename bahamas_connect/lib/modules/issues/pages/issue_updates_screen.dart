import 'dart:developer';
import 'dart:io';
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/issues/provider/issue_report_provider.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../core/utils/app_colors.dart';
import '../../mp_team/provider/mp_team_add_edit_model.dart';

class IssueUpdatesScreen extends StatefulWidget {
  const IssueUpdatesScreen({super.key});

  @override
  State<IssueUpdatesScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<IssueUpdatesScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // context.read<MpTeamProvider>().fetchMpTeam();
      final mpTeamProvider = context.read<MpTeamProvider>();
      mpTeamProvider.nameController.clear();
      mpTeamProvider.roleController.clear();
      mpTeamProvider.emailController.clear();
      // context.read<ProfileProvider>().fetchProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Add Updates"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Consumer<IssueReportProvider>(
            builder: (context, issueReportProvider, child) {
              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Full name
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () {},
                            child: BahamasButton(
                              height: 120,
                              textSize: 15,
                              radius: BorderRadius.circular(20),
                              prefixIcon: Icon(Icons.photo),
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) {
                                    return ListView(
                                      shrinkWrap: true,
                                      children: [
                                        SizedBox(height: 10.h),
                                        Center(
                                          child: Container(
                                              height: 3.h,
                                              width: 40.w,
                                              color: AppColors.blackBlue),
                                        ),
                                        SizedBox(height: 25.h),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 16.w),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: InkWell(
                                                  onTap: () {
                                                    issueReportProvider
                                                        .getImageCamera(
                                                            context);
                                                  },
                                                  child: Container(
                                                    height: 45.h,
                                                    decoration: BoxDecoration(
                                                      color: AppColors.primary,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                    ),
                                                    child: Center(
                                                      child: Text("Camera",
                                                          style: GoogleFonts
                                                              .poppins(
                                                                  fontSize:
                                                                      16.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color: AppColors
                                                                      .white)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10.w),
                                              Expanded(
                                                child: InkWell(
                                                  onTap: () {
                                                    issueReportProvider
                                                        .getImageGallery(
                                                            context);
                                                  },
                                                  child: Container(
                                                    height: 45.h,
                                                    decoration: BoxDecoration(
                                                      color: AppColors.primary,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                    ),
                                                    child: Center(
                                                      child: Text("Gallery",
                                                          style: GoogleFonts
                                                              .poppins(
                                                                  fontSize:
                                                                      16.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color: AppColors
                                                                      .white)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 50.h),
                                      ],
                                    );
                                  },
                                );
                              },
                              buttonText: " Add Media (Optional)",
                              fontWeight: FontWeight.w700,
                              textColor: AppColors.black,
                              buttonColor: AppColors.whiteE3E3,
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          BahamasTextFormField(
                            maxLines: null,
                            keyboardType: TextInputType.multiline,
                            // controller: mpTeamProvider.nameController,
                            controller:
                                issueReportProvider.descriptionController,
                            label: "Description",
                            hintText: "Enter Descriptions for the Update",
                            // inputFormatters: [LengthLimitingTextInputFormatter(25)],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Description is required";
                              } else if (value.length < 20) {
                                return "Description must be atleast 20 character long.";
                              }
                              return null;
                            },

                            // prefixIcon: Container(
                            //   padding: EdgeInsets.symmetric(vertical: 14),
                            //   height: 40,
                            //   child: Image.asset(
                            //     AppAssets.userIcon,
                            //     height: 20,
                            //     fit: BoxFit.contain,
                            //   ),
                            // ),
                            // controller: authProvider.nameController,
                          ),
                          issueReportProvider.imagePath != null
                              ? Container(
                                  margin: EdgeInsets.only(top: 20),
                                  width: 100,
                                  height: 150,
                                  child: Image.file(
                                    File(issueReportProvider.imagePath!.path),
                                    fit: BoxFit.contain,
                                    height: 150,
                                    width: 100,
                                  ),
                                )
                              : SizedBox(),
                        ],
                      ),
                    ),

                    // SizedBox(
                    //   height: h * 0.75,
                    // ),
                    hSizedBox2,
                    issueReportProvider.isLoading
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : Container(
                            margin: EdgeInsets.only(bottom: 40),
                            child: BahamasButton(
                              height: 55,
                              radius: BorderRadius.circular(98),
                              width: MediaQuery.of(context).size.width,
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  issueReportProvider
                                      .changeIssueStatus("Resolved");
                                }
                              },
                              textSize: 16,
                              buttonText: "Update Stage",
                            ),
                          ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
