import 'package:flutter/material.dart';

import '../../main.dart';
class NavigationHelper {
  NavigationHelper._();

  static dynamic navigateToPage(String page, { Map<dynamic, dynamic>? arguments }) {
    Navigator.pushNamed(navKey.currentContext!, page, arguments: arguments) ;
  }

  static dynamic navigateToPageWithReplacement(String page, { Map<dynamic, dynamic>? arguments }) {
    Navigator.pushReplacementNamed(navKey.currentContext!, page, arguments: arguments) ;
  }

  static dynamic navigateToPageWithClearBackStack(String page, {Map<dynamic, dynamic>? arguments}) {
    Navigator.pushNamedAndRemoveUntil(
        navKey.currentContext!, page, (route) => false, arguments: arguments);
  }

}