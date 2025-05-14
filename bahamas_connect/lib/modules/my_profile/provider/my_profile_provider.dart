import 'package:flutter/material.dart';

class MyProfileProvider with ChangeNotifier{
  TextEditingController countryCodeController = TextEditingController();
  String? areaName;
  List areaNameList = ["Jaipur","Nagour","Ajmer"];

  void selectArea(String area){
    areaName = area;
    notifyListeners();
  }

  bool isNotification = true;
  void updateNotification(bool notificationStatus){
    isNotification = notificationStatus;
    notifyListeners();
  }
}