import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/issues/provider/issue_report_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../components/Bahamas_modal.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/issues/widget/issues_reported_widgets.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_date_time_formatter.dart';

class IssuesReportedScreen extends StatefulWidget {
  const IssuesReportedScreen({super.key});

  @override
  State<IssuesReportedScreen> createState() => _IssuesReportedScreenState();
}

class _IssuesReportedScreenState extends State<IssuesReportedScreen> {
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final issueReportProvider =
          Provider.of<IssueReportProvider>(context, listen: false);
      await issueReportProvider.fetchIssueReports(context);
    });
  }

  void showFilterDialog(BuildContext context) {
    final List<String> categories = [
      "All",
      "Received",
      "In Progress",
      "Resolved"
    ];
    final provider = Provider.of<IssueReportProvider>(context, listen: false);
    String? selectedCategory;

    DateTime selectedDate = DateTime.now();
    final screenWidth = MediaQuery.of(context).size.width;

    showDialog(
      context: context,
      builder: (context) => Center(
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          child: Consumer<IssueReportProvider>(
            builder: (context, issueReportProvider, child) {
              return SizedBox(
                width: screenWidth * 0.9,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Container(
                            padding: EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.close,
                              color: AppColors.white,
                              size: 12,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                          children: [
                            BahamasTextWidget(
                              text: "Filter Reports",
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Date Picker Button
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     const BahamasTextWidget(
//                                       text: "Select Date",
//                                       // fontWeight: FontWeight.w600,
//                                       // fontSize: 15,
//                                     ),
//                                     TextButton(
//                                       onPressed: () async {
//                                         final pickedDate = await showDatePicker(
//                                           context: context,
//                                           initialDate: selectedDate,
//                                           firstDate: DateTime(2020),
//                                           lastDate: DateTime(2100),
//                                         );
//                                         if (pickedDate != null) {
// issueReportProvider.setFilterDate(pickedDate);
//                                           // setState(() {
//                                           //   selectedDate = pickedDate;
//                                           // });
//                                         }
//                                       },
//                                       child: Text("${issueReportProvider.filterSelectedDate.toLocal()}".split(' ')[0]),
//                                     ),
//                                   ],
//                                 ),

                                const SizedBox(height: 16),

                                // Category Chips
                                const BahamasTextWidget(
                                  text: "Select Category",
                                  // fontWeight: FontWeight.w600,
                                  // fontSize: 15,
                                ),
                                Wrap(
                                  spacing: 8,
                                  children: categories.map<Widget>((category) {
                                    return FilterChip(
                                      label: Text(category),
                                      selected:
                                          provider.selectedCategory == category,
                                      // selected: selectedCategory == category,
                                      onSelected: (bool selected) {
                                        log('clicked');
                                        provider.setSelectedCategory(category);
                                        // setState(() {
                                        //   selectedCategory = selected ? category : null;
                                        // });
                                      },
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                            // Transform.translate(
                            //   offset: Offset(0, -15),
                            //   child: Container(
                            //     height: 100,
                            //     width: 100,
                            //     decoration: BoxDecoration(
                            //       color: topColor ?? AppColors.secondary,
                            //       shape: BoxShape.circle,
                            //     ),
                            //     child: Center(
                            //       child: Icon(
                            //         iconData ?? Icons.check_rounded,
                            //         color: AppColors.white,
                            //         size: 70,
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            BahamasTextWidget(
                              text: "",
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                            ),
                            const SizedBox(height: 8),
                            BahamasTextWidget(
                              text: "",
                              fontSize: 16,
                              color: AppColors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                            const SizedBox(height: 24),
                            BahamasButton(
                              radius: BorderRadius.circular(98),
                              onTap: () {
                                issueReportProvider.filterReports();
                                Navigator.pop(context);
                              },
                              buttonText: "Apply Filter",
                            ),
                            hSizedBox2,
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Issues Reported"),
      body: Consumer<IssueReportProvider>(
        builder: (context, issueReportProvider, child) {
          final issueReport =
              issueReportProvider.filteredIssueReportModel?.data.docs ?? [];
          return issueReportProvider.isLoading
              ? SizedBox(
                  height: MediaQuery.of(context).size.height * 0.8,
                  child: Center(child: CircularProgressIndicator()))
              : Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: BahamasTextFormField(
                              onChanged: (value) {
                                issueReportProvider.filterIssues(value);
                              },
                              controller: issueReportProvider.queryController,
                              isValidator: false,
                              prefixIcon: Icon(Icons.search),
                              suffixIcon:
                                  issueReportProvider.queryController.text != ''
                                      ? InkWell(
                                          onTap: () {
                                            issueReportProvider.queryController
                                                .clear();
                                            issueReportProvider
                                                .filterIssues("");
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: Icon(Icons.cancel_outlined))
                                      : SizedBox(),
                              hintText:
                                  "Search by title, Status, or description",
                            ),
                          ),
                          wSizedBox1,
                          InkWell(
                            onTap: () {
                              showFilterDialog(context);
                            },
                            child: Container(
                              height: 48,
                              width: 48,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              padding: EdgeInsets.all(15),
                              child: Image.asset(AppAssets.filterIcon),
                            ),
                          ),
                        ],
                      ),
                      hSizedBox1,
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () async {
                            await issueReportProvider
                                .fetchIssueReports(context);
                          },
                          child: issueReportProvider.isLoading
                              ? Center(child: CircularProgressIndicator())
                              : issueReportProvider.filteredIssueReportModel ==
                                          null ||
                                      issueReport.isEmpty
                                  ? Center(child: Text("No issues found"))
                                  : issueReport.isEmpty
                                      ? Center(
                                          child: CircularProgressIndicator(),
                                        )
                                      : ListView.builder(
                                          itemCount: issueReport.length,
                                          itemBuilder: (context, index) {
                                            final issueData =
                                                issueReportProvider
                                                    .filteredIssueReportModel!
                                                    .data
                                                    .docs?[index];
                                            DateTime parsed = DateTime.parse(
                                                issueData!.dateReported);
                                            String formattedTime = DateFormat(
                                                    'd MMM, yyyy hh:mm a')
                                                .format(parsed.toLocal());
                                            final date = changeDateFormatHs(
                                                parsed.toString());
                                            log(formattedTime);
                                            return IssuesReportedWidget(
                                              status: issueData.status,
                                              title: issueData.title,
                                              id: issueData.id,
                                              issueId: issueData.titleId,
                                              dateTime: formattedTime,
                                            );
                                          },
                                        ),
                        ),
                      ),
                      // IssuesReportedWidget(status: "Resolved"),
                      // IssuesReportedWidget(status: ""),
                      // IssuesReportedWidget(status: "Resolved"),
                      // IssuesReportedWidget(status: "In Progress"),
                      // IssuesReportedWidget(status: ""),
                      // IssuesReportedWidget(status: ""),
                      // IssuesReportedWidget(status: "In Progress"),
                    ],
                  ),
                );
        },
      ),
    );
  }
}
