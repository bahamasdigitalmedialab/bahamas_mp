import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/issues/widget/issues_reported_widgets.dart';
import 'package:flutter/material.dart';

class IssuesReportedScreen extends StatefulWidget {
  const IssuesReportedScreen({super.key});

  @override
  State<IssuesReportedScreen> createState() => _IssuesReportedScreenState();
}

class _IssuesReportedScreenState extends State<IssuesReportedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Issues Reported"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: BahamasTextFormField(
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
                IssuesReportedWidget(status: "Resolved"),
                IssuesReportedWidget(status: ""),
                IssuesReportedWidget(status: "Resolved"),
                IssuesReportedWidget(status: "In Progress"),
                IssuesReportedWidget(status: ""),
                IssuesReportedWidget(status: ""),
                IssuesReportedWidget(status: "In Progress"),
              ],
            ),
          )
        ],
      ),
    );
  }
}
