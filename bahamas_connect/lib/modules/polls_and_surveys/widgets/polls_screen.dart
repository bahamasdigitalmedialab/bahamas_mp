import 'package:bahamas_connect/modules/polls_and_surveys/widgets/polls_survey_list_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PollsScreen extends StatefulWidget {
  const PollsScreen({super.key});

  @override
  State<PollsScreen> createState() => _PollsScreenState();
}

class _PollsScreenState extends State<PollsScreen> {
  List status = ["Active", "Inactive", "Active", "Active", "Active", "Inactive"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 20.h, bottom: 80.h),
        child: ListView.builder(
          itemCount: status.length,
          itemBuilder: (context, index) {
            var data = status[index];
            return PollsAndSurveyListDetails(data: data, isPoll: true, text: 'Poll');
          },
        ),
      ),
    );
  }
}
