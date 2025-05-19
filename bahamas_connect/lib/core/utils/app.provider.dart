
import 'package:bahamas_connect/modules/authentication/provider/login_provider.dart';
import 'package:bahamas_connect/modules/profile/profile_provider.dart';

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../modules/authentication/provider/authentication_provider.dart';
import '../../modules/constituency/provider/constituency_provider.dart';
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

/// Fetch Profile data
    ChangeNotifierProvider(create: (context) => ProfileProvider()),


    ChangeNotifierProvider(create: (context) => DashboardProvider()),
    ChangeNotifierProvider(create: (context) => MpTeamProvider()),
    ChangeNotifierProvider(create: (context) => GroupListProvider()),


    //get constituency-list
    ChangeNotifierProvider(create: (context) => ConstituencyProvider()),


  ];
}
