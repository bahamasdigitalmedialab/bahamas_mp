import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/modules/access_analytics/access_analytics_screen.dart';
import 'package:bahamas_connect/modules/access_forums/pages/access_forums_screen.dart';
import 'package:bahamas_connect/modules/access_forums/widgets/comment_list_screen.dart';
import 'package:bahamas_connect/modules/access_forums/widgets/comment_reply_screen.dart';
import 'package:bahamas_connect/modules/access_forums/widgets/edit_thread_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/account_created_successfully_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/forgot_password_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/set_password_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/signin_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/signup_screen.dart';
import 'package:bahamas_connect/modules/authentication/pages/verify_otp_screen.dart';
import 'package:bahamas_connect/modules/change_password/change_password_screen.dart';
import 'package:bahamas_connect/modules/create_new_event_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/completed_event_details_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/event_calender_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/live_event_details_screen.dart';
import 'package:bahamas_connect/modules/event_calender/pages/review_screen.dart';
import 'package:bahamas_connect/modules/home/pages/dashboard_tab_screen.dart';
import 'package:bahamas_connect/modules/issues/pages/issue_detailed_screen.dart';
import 'package:bahamas_connect/modules/issues/pages/issues_reported_screen.dart';
import 'package:bahamas_connect/modules/manage_policy/manage_policy_screen.dart';
import 'package:bahamas_connect/modules/manage_policy/widgets/add_new_policy_screen.dart';
import 'package:bahamas_connect/modules/manage_policy/widgets/policy_details_screen.dart';
import 'package:bahamas_connect/modules/mp_team/pages/add_member_screen.dart';
import 'package:bahamas_connect/modules/my_profile/my_profile_screen.dart';
import 'package:bahamas_connect/modules/notification/notification_screen.dart';
import 'package:bahamas_connect/modules/onBoarding/onBoarding.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/polls_and_surveys_screen.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/widgets/add_new_poll_screen.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/widgets/create_polls_screen.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/widgets/create_survey_screen.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/widgets/edit_surveys_screen.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/widgets/polls_download_screen.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/widgets/survey_download_screen.dart';
import 'package:bahamas_connect/modules/review/pages/review_scrreen.dart';
import 'package:bahamas_connect/modules/splash/splash.dart';
import 'package:bahamas_connect/modules/terms_and_policies/terms_and_policies_screen.dart';
import 'package:bahamas_connect/modules/terms_and_policies/widgets/about_us_screen.dart';
import 'package:bahamas_connect/modules/terms_and_policies/widgets/privacy_policy_screen.dart';
import 'package:bahamas_connect/modules/terms_and_policies/widgets/terms_and_condition_screen.dart';
import 'package:flutter/material.dart';

class RouteManager {
  RouteManager._();

  static Map<String, Widget Function(BuildContext context)> routes = {
    AppRoutes.splash: (context) => const Splash(),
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
    AppRoutes.accessForums: (context) => const AccessForumsScreen(),
    AppRoutes.issuesReported: (context) => const IssuesReportedScreen(),
    AppRoutes.issueDetailed: (context) => const IssueDetailedScreen(),
    AppRoutes.eventCalender: (context) => const EventCalenderScreen(),
    AppRoutes.liveEventDetails: (context) => const LiveEventDetailsScreen(),
    AppRoutes.eventReview: (context) => const EventReviewScreen(),
    AppRoutes.completedEventDetails: (context) => const CompletedEventDetailsScreen(),
    AppRoutes.termsAndPoliciesScreen: (context) => const TermsAndPoliciesScreen(),
    AppRoutes.privacyPolicyScreen: (context) => const PrivacyPolicyScreen(),
    AppRoutes.aboutUsScreen: (context) => const AboutUsScreen(),
    AppRoutes.termsAndConditionScreen: (context) => const TermsAndConditionScreen(),
    AppRoutes.changePasswordScreen: (context) => const ChangePasswordScreen(),
    AppRoutes.myProfileScreen: (context) => const MyProfileScreen(),
    AppRoutes.notificationScreen: (context) => const NotificationScreen(),
    AppRoutes.managePolicyScreen: (context) => const ManagePolicyScreen(),
    AppRoutes.policyDetailsScreen: (context) => const PolicyDetailsScreen(),
    AppRoutes.addNewPolicyScreen: (context) => const AddNewPolicyScreen(),
    AppRoutes.addNewPollScreen: (context) => const AddNewPollScreen(),
    AppRoutes.editSurveysScreen: (context) => const EditSurveysScreen(),
    AppRoutes.pollsAndSurveysScreen: (context) => const PollsAndSurveysScreen(),
    AppRoutes.createSurveyScreen: (context) => const CreateSurveyScreen(),
    AppRoutes.createPollsScreen: (context) => const CreatePollsScreen(),
    AppRoutes.pollsDownloadScreen: (context) => const PollsDownloadScreen(),
    AppRoutes.surveyDownloadScreen: (context) => const SurveyDownloadScreen(),
    AppRoutes.commentReplyScreen: (context) => const CommentReplyScreen(),
    AppRoutes.commentListScreen: (context) => const CommentListScreen(),
    AppRoutes.editThreadScreen: (context) => const EditThreadScreen(),
    AppRoutes.accessAnalyticsScreen: (context) => const AccessAnalyticsScreen(),
    AppRoutes.createNewEventScreen: (context) => const CreateNewEventScreen(),
    AppRoutes.reviewPage: (context) => const ReviewPage(),
  };
}
