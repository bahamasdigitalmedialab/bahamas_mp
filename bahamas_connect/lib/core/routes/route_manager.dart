import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/modules/access_bill_proposed/screens/bill_updates_screen.dart';
import 'package:bahamas_connect/modules/access_bill_proposed/screens/proposal_detail_screen.dart';
import 'package:bahamas_connect/modules/access_forums/pages/access_forums_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/account_created_successfully_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/forgot_password_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/set_password_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/signin_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/signup_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/verify_otp_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/completed_event_details_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/event_calender_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/live_event_details_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/location_picker_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/review_screen.dart';
import 'package:bahamas_connect/modules/home/pages/dashboard_tab_screen.dart';
import 'package:bahamas_connect/modules/issues/pages/issue_detailed_screen.dart';
import 'package:bahamas_connect/modules/issues/pages/issues_reported_screen.dart';
import 'package:bahamas_connect/modules/manage_policy/widgets/edit_policy_screen.dart';
import 'package:bahamas_connect/modules/mp_team/pages/add_member_screen.dart';
import 'package:bahamas_connect/modules/onBoarding/onBoarding.dart';
import 'package:flutter/material.dart';

import '../../modules/access_analytics/access_analytics_screen.dart';
import 'package:bahamas_connect/modules/massage/pages/blocked_user_screen.dart';
import '../../modules/access_bill_proposed/screens/bill_proposal_list_screen.dart';
import '../../modules/access_forums/pages/create_thread.dart';
import '../../modules/access_forums/widgets/comment_list_screen.dart';
import '../../modules/access_forums/widgets/comment_reply_screen.dart';
import '../../modules/access_forums/widgets/edit_thread_screen.dart';
import '../../modules/change_password/change_password_screen.dart';
import '../../modules/event_calender/pages/create_feedback_question_screen.dart';
import '../../modules/event_calender/pages/create_new_event_screen.dart';

import '../../modules/event_calender/pages/testChart.dart';
import '../../modules/issues/pages/issue_updates_screen.dart';
import '../../modules/manage_policy/manage_policy_screen.dart';
import '../../modules/manage_policy/widgets/add_new_policy_screen.dart';
import '../../modules/manage_policy/widgets/policy_details_screen.dart';
import '../../modules/mp_team/pages/edit_member_screen.dart';
import '../../modules/my_profile/my_profile_screen.dart';
import '../../modules/notification/notification_screen.dart';
import '../../modules/polls_and_surveys/pages/add_new_survey_screen.dart';
import '../../modules/polls_and_surveys/pages/add_new_poll_screen.dart';
import '../../modules/polls_and_surveys/pages/edit_surveys_screen.dart';
import '../../modules/polls_and_surveys/pages/polls_and_surveys_screen.dart';
import '../../modules/polls_and_surveys/pages/polls_download_screen.dart';
import '../../modules/polls_and_surveys/pages/polls_questions_screen.dart';
import '../../modules/polls_and_surveys/pages/survey_download_screen.dart';
import '../../modules/polls_and_surveys/pages/survey_questions_screen.dart';
import '../../modules/review/pages/review_scrreen.dart';
import '../../modules/splash/splashScreen.dart';
import '../../modules/terms_and_policies/terms_and_policies_screen.dart';
import '../../modules/terms_and_policies/widgets/about_us_screen.dart';
import '../../modules/terms_and_policies/widgets/privacy_policy_screen.dart';
import '../../modules/terms_and_policies/widgets/terms_and_condition_screen.dart';

class RouteManager {
  // RouteManager._();
  static Map<String, WidgetBuilder> getRoutes(RouteSettings settings) {
    final Object? args = settings.arguments;

    return {
      AppRoutes.splash: (context) => const SplashScreen(),
      AppRoutes.onBoarding: (context) => const OnBoarding(),
      AppRoutes.signup: (context) => const SignupScreen(),
      AppRoutes.signin: (context) => const SigninScreen(),
      AppRoutes.otpVerification: (context) => const VerifyOtpScreen(),
      AppRoutes.setPassword: (context) => const SetPasswordScreen(),
      AppRoutes.forgotPassword: (context) => const ForgotPasswordScreen(),
      AppRoutes.accountSuccessfully: (context) =>
          const AccountSuccessfullyScreen(),
      AppRoutes.dashboard: (context) => const DashboardTabScreen(),
      AppRoutes.addMember: (context) => const AddMemberScreen(),
      AppRoutes.editMember: (context) {
        Map argument = args as Map;
        return EditMemberScreen(
          model: argument["model"],
        );
      },
      AppRoutes.accessForums: (context) => const AccessForumsScreen(),
      AppRoutes.issuesReported: (context) => const IssuesReportedScreen(),
      AppRoutes.issueDetailed: (context) => const IssueDetailedScreen(),
      AppRoutes.issueUpdates: (context) => const IssueUpdatesScreen(),
      AppRoutes.billUpdates: (context) => const BillUpdatesScreen(),

      AppRoutes.eventCalender: (context) => const EventCalenderScreen(),
      AppRoutes.liveEventDetails: (context) {
        Map argument = args as Map;
        return LiveEventDetailsScreen(
          eventId: argument["eventId"],
        );
      },
      AppRoutes.eventReview: (context) => const EventReviewScreen(),
      AppRoutes.completedEventDetails: (context) {
        Map argument = args as Map;
        return CompletedEventDetailsScreen(
          eventId: argument["eventId"],
        );
      },

      AppRoutes.termsAndPoliciesScreen: (context) =>
          const TermsAndPoliciesScreen(),
      AppRoutes.privacyPolicyScreen: (context) => const PrivacyPolicyScreen(),
      AppRoutes.aboutUsScreen: (context) => const AboutUsScreen(),
      AppRoutes.termsAndConditionScreen: (context) =>
          const TermsAndConditionScreen(),
      AppRoutes.billProposalListScreen: (context) =>
          const BillProposalListScreen(),
      AppRoutes.proposalDetailScreen: (context) {
        Map argument = args as Map;
        return ProposalDetailScreen(
          proposalId: argument["proposalId"],
        );
      },
      // AppRoutes.pdfViewerScreen: (context){
      //   Map argument = args as Map;
      //   return PdfViewerScreen(
      //     pdfUrl: argument['pdfUrl'],
      //   );
      // },
      AppRoutes.changePasswordScreen: (context) => const ChangePasswordScreen(),
      AppRoutes.myProfileScreen: (context) => const MyProfileScreen(),
      AppRoutes.notificationScreen: (context) => const NotificationScreen(),
      AppRoutes.managePolicyScreen: (context) => const ManagePolicyScreen(),
      AppRoutes.policyDetailsScreen: (context) {
        Map argument = args as Map;
        return PolicyDetailsScreen(policyId: argument["policyId"]);
      },
      AppRoutes.addNewPolicyScreen: (context) => AddNewPolicyScreen(),

      AppRoutes.editPolicyScreen: (context) {
        Map arguments = args as Map;
        return EditPolicyScreen(
          policyId: arguments["policyId"],
        );
      },
      AppRoutes.addNewPollScreen: (context) => AddNewPollScreen(),
      AppRoutes.addNewSurveyScreen: (context) => const AddNewSurveyScreen(),
      AppRoutes.editSurveysScreen: (context){
        Map argument = args as Map;

        return   EditSurveysScreen(
          dataModel : argument['dataModel'],
        );
      },
      AppRoutes.pollsAndSurveysScreen: (context) =>
          const PollsAndSurveysScreen(),
      // AppRoutes.createSurveyScreen: (context) => const CreateSurveyScreen(),
      AppRoutes.createFeedbackScreen: (context) => CreateFeedbackScreen(),

      AppRoutes.surveyQuestionScreen: (context) {
        Map argument = args as Map;
        return SurveyQuestionScreen(
          pollSurveyId: argument['pollSurveyId'],
        );
      },
      AppRoutes.pollsQuestionScreen: (context) {
        Map argument = args as Map;
        return PollsQuestionScreen(
          pollSurveyId: argument['pollSurveyId'],
          showResult: argument['showResult'],
        );
      },
      AppRoutes.pollsDownloadScreen: (context) {
        Map argument = args as Map;
        return PollsDownloadScreen(
          pollSurveyId: argument["pollSurveyId"],
        );
      },
      AppRoutes.surveyDownloadScreen: (context) => const SurveyDownloadScreen(),
      AppRoutes.commentReplyScreen: (context) {
        Map argument = args as Map;
        return CommentReplyScreen(
          pageTitle: argument["pageTitle"],
          threadId: argument["threadId"],
        );
      },
      AppRoutes.commentListScreen: (context) {
        Map argument = args as Map;
        return CommentListScreen(
          pageTitle: argument["pageTitle"],
        );
      },
      AppRoutes.editThreadScreen: (context) => EditThreadScreen(),
      AppRoutes.addThreadScreen: (context){
          Map argument = args as Map;

          return  CreateNewThread(
              forumId : argument["forumId"]
        );

      },
      AppRoutes.accessAnalyticsScreen: (context) =>
          const AccessAnalyticsScreen(),
      AppRoutes.createNewEventScreen: (context) => const CreateNewEventScreen(),
      AppRoutes.locationPickerScreen: (context) => MapPickerScreen(),
      AppRoutes.testChart: (context) => MoveTrackerWidget(),
      AppRoutes.blockedAccountsPage: (context) => BlockedUserScreen(),
      AppRoutes.reviewPage: (context) {
        Map argument = args as Map;
        return ReviewPage(
          eventId: argument["eventId"],
        );
      },
    };
  }
}
