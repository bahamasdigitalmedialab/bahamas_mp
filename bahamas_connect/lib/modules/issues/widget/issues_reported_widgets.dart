import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/modules/issues/provider/issue_report_provider.dart';
import 'package:provider/provider.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_date_time_formatter.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';

class IssuesReportedWidget extends StatelessWidget {
  final String status;
  final String title;
  final String issueId;
  final String dateTime;
final String id;
  final VoidCallback? onTap;
  const IssuesReportedWidget(
      {super.key,
      required this.status,
      required this.title,
      required this.issueId,
      required this.id,
      required this.dateTime,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    var role = sp?.getStringList(LocalConfig.roles);
    // final date = changeDateFormatHs(dateTime);
    return InkWell(
      onTap: role!.contains('Issue Manager') ?onTap ??
              () async {
            final issueProvider = Provider.of<IssueReportProvider>(context, listen: false);
            issueProvider.selectedIssueId = id;
            // await issueProvider.fetchIssueDetail();
            await Navigator.pushNamed(
              context,
              AppRoutes.issueDetailed,
            );
          }  : (){
      Utils.toastMessage("You Are Not Authorised");
    },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
        ),
        child: Row(
          children: [
            wSizedBox1,
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                  color: AppColors.secondaryLight,
                  borderRadius: BorderRadius.circular(23)),
              child: Center(
                child: Icon(
                  Icons.error,
                  size: 30,
                  color: AppColors.secondary,
                ),
              ),
            ),
            wSizedBox2,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: BahamasTextWidget(
                          textAlign: TextAlign.left,
                          text: "Issue ID# : $issueId",
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                        decoration: BoxDecoration(
                          color: status == "Resolved"
                              ? Color(0xffffffff7ED954)
                              : status == "In Progress"
                                  ? AppColors.yellow
                                  : AppColors.yellow,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: BahamasTextWidget(
                          text: status == "Resolved"
                              ? "Resolved"
                              : status == "In Progress"
                                  ? "In Progress"
                                  : "Received",
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: status == "Resolved"
                              ? AppColors.black
                              : AppColors.black,
                        ),
                      )
                    ],
                  ),
                  // hSizedBox,
                  BahamasTextWidget(
                    text: title ?? "N/a",
                    fontSize: 16,
                    maxLines: null,
                    textAlign: TextAlign.start,
                    fontWeight: FontWeight.w700,
                  ),
                  // hSizedBox,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        color: AppColors.grey,
                        size: 12,
                      ),
                      wSizedBox,
                      BahamasTextWidget(
                        text: dateTime,
                        // text: "28 Feb, 2025 11:30 AM",
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey,
                      ),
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
