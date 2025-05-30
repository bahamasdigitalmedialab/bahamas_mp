import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/issues/provider/issue_report_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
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
      final issueReportProvider = Provider.of<IssueReportProvider>(context, listen: false);
      await issueReportProvider.fetchIssueReports(context);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Issues Reported"),
      body: Consumer<IssueReportProvider>(builder: (context, issueReportProvider, child) {
        final issueReport = issueReportProvider.filteredIssueReportModel!.data.docs;
       return Padding(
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
                     prefixIcon: Icon(Icons.search),
                     hintText: "Search name, email, or role",
                   ),
                 ),
                 wSizedBox1,
                 InkWell(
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
                   await issueReportProvider.fetchIssueReports(context);
                 },
                 child: issueReportProvider.isLoading ? Center(child: CircularProgressIndicator()):
                 issueReportProvider.filteredIssueReportModel == null ||
                     issueReport!.isEmpty
                     ? Center(child: Text("No issues found"))
                     :
                 issueReport.isEmpty ? Center(child: CircularProgressIndicator(),): ListView.builder( itemCount:  issueReport.length,
                   itemBuilder: (context, index) {
                     final issueData = issueReportProvider
                         .filteredIssueReportModel!.data.docs?[index];
                   DateTime parsed = DateTime.parse(issueData!.dateReported);
                   String formattedTime = DateFormat('d MMM, yyyy hh:mm a').format(parsed.toLocal());
                     final date = changeDateFormatHs(parsed.toString());
                   log(formattedTime);
                   return   IssuesReportedWidget(status: issueData.status,
                     title: issueData.title,
                     id: issueData.id,
                     issueId: issueData.titleId,dateTime: formattedTime,);
                 },),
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
      },),

    );
  }
}
