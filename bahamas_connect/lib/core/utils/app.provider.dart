
import 'package:bahamas_connect/modules/access_forums/provider/access_forums_provider.dart';
import 'package:bahamas_connect/modules/access_forums/provider/thread_provider.dart';
import 'package:bahamas_connect/modules/authentication/provider/login_provider.dart';
import 'package:bahamas_connect/modules/event_calender/provider/calender_provider.dart';
import 'package:bahamas_connect/modules/event_calender/provider/feedback_provider.dart';
import 'package:bahamas_connect/modules/home/provider/home_provider.dart';
import 'package:bahamas_connect/modules/issues/provider/issue_report_provider.dart';
import 'package:bahamas_connect/modules/my_profile/provider/my_profile_provider.dart';
import 'package:bahamas_connect/modules/my_profile/provider/profile_provider.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_provider.dart';

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../modules/authentication/provider/authentication_provider.dart';
import '../../modules/constituency/provider/constituency_provider.dart';
import '../../modules/event_calender/provider/event_provider.dart';
import '../../modules/home/provider/dashboard_provider.dart';
import '../../modules/massage/provider/massage_provider.dart';
import '../../modules/mp_team/provider/mp_team_provider.dart';
import '../../modules/onBoarding/provider/on_boarding_provider.dart';
import '../../modules/splash/provider/splash_provider.dart';

class AppProvider {
  static final List<SingleChildWidget> appProviders = [
    ChangeNotifierProvider(create: (context) => SplashProvider()),
    ChangeNotifierProvider(create: (context) => OnBoardingProvider()),
    ChangeNotifierProvider(create: (context) => AuthenticationProvider()),
//SignIn and SignUp Provider
    ChangeNotifierProvider(create: (context) => LoginProvider()),
    //Access Forum/Thread Provider
    ChangeNotifierProvider(create: (context) => AccessForumsProvider()),
    ChangeNotifierProvider(create: (context) => ThreadProvider()),

/// Fetch Issue Reposted List
    ChangeNotifierProvider(create: (context) => IssueReportProvider()),
/// Fetch Profile data
    ChangeNotifierProvider(create: (context) => ProfileProvider()),
    ChangeNotifierProvider(create: (context) => PollsProvider()),
    ChangeNotifierProvider(create: (context) => MyProfileProvider()),
    ChangeNotifierProvider(create: (context) => HomeProvider()),


    ChangeNotifierProvider(create: (context) => DashboardProvider()),
    ChangeNotifierProvider(create: (context) => MpTeamProvider()),
    // ChangeNotifierProvider(create: (context) => GroupListProvider()),
    ChangeNotifierProvider(create: (context) => MessageProvider()),

//Calender - Events
    ChangeNotifierProvider(create: (context) => CalenderProvider()),
    ChangeNotifierProvider(create: (context) => EventProvider()),
    ChangeNotifierProvider(create: (context) => FeedbackProvider()),

    //get constituency-list
    ChangeNotifierProvider(create: (context) => ConstituencyProvider()),


  ];
}
