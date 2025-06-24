import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/pages/polls_survey_list_details.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_surveys_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SurveysScreen extends StatefulWidget {
  const SurveysScreen({super.key});

  @override
  State<SurveysScreen> createState() => _SurveysScreenState();
}

class _SurveysScreenState extends State<SurveysScreen> {
  List status = ["Active", "Inactive", "Active", "Active", "Active", "Inactive"];
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final provider = Provider.of<PollsAndSurveysProvider>(context, listen: false);
  //     provider.fetchSurveys();
  //   },);
  //   super.initState();
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<PollsAndSurveysProvider>(
        builder: (context, pollsAndSurveysProvider, _) {
          final survey = pollsAndSurveysProvider.filteredSurveys?.docs ?? [];
          return pollsAndSurveysProvider.isLoading ? Center(child: CircularProgressIndicator(),):RefreshIndicator(
            onRefresh: () => pollsAndSurveysProvider.fetchSurveys(),
            child: Padding(
              padding: EdgeInsets.only(left: 16.w, right: 16.w,top: 20.h,bottom: 80.h),
              child: SingleChildScrollView(
                child: Column(
                  // shrinkWrap: true,
                  children: [
                    if(survey.isEmpty)
                      SizedBox(height: MediaQuery.of(context).size.height * 0.7,
                          child: Center(child: BahamasTextWidget(text: "No Survey Found"),)),
                    if(survey.isNotEmpty)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: AlwaysScrollableScrollPhysics(),
                      itemCount: survey.length,
                      itemBuilder: (context, index) {
                        var data = survey[index];
                        return PollsAndSurveyListDetails(index : index,data: data, isPoll: false, text: 'Surveys',);
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },

      ),
    );
  }
}
