import 'package:flutter/material.dart';

class NavigatorService {
  NavigatorService._();

  static final NavigatorService _instance = NavigatorService._();

  factory NavigatorService() {
    return _instance;
  }

 static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}
