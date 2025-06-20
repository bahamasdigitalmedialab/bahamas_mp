import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/pages/polls_survey_list_details.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_surveys_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class PollsScreen extends StatefulWidget {
  const PollsScreen({super.key});

  @override
  State<PollsScreen> createState() => _PollsScreenState();
}

class _PollsScreenState extends State<PollsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<PollsAndSurveysProvider>(context, listen: false);
      provider.fetchPolls();
    },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Consumer<PollsAndSurveysProvider>(builder: (context, pollsAndSurveysProvider, child)  {
      final polls = pollsAndSurveysProvider.pollsModel?.docs ?? [];
        return pollsAndSurveysProvider.isLoading ? Center(child: CircularProgressIndicator(),) :Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 20.h, bottom: 80.h),
          child:SingleChildScrollView(
            child: RefreshIndicator(
              onRefresh: () {
                return  pollsAndSurveysProvider.fetchPolls();
              },
              child: Column(
                // shrinkWrap: true,
                children: [
                  if(polls.isEmpty)
                  SizedBox(
                      height: MediaQuery.of(context).size.height * 0.7,
                      child: Center(child: BahamasTextWidget(text: "No Polls Found"),)),
                  if(polls.isNotEmpty)
                  ListView.builder(
                    shrinkWrap: true,
                     physics: NeverScrollableScrollPhysics(),
                     itemCount: polls.length ?? 0,
                     itemBuilder: (context, index) {
                       var data = polls[index];
                       return PollsAndSurveyListDetails(index : index + 1,data: data, isPoll: true, text: 'Poll');
                     },
                   ),
                ],
              ),
            ),
          )
        );
      },

      ),
    );
  }
}
