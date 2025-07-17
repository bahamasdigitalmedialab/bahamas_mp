import 'dart:developer';


import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/core/services/repository/notification_repository.dart';
import 'package:flutter/material.dart';

import '../../../core/services/network/networkapiServices.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';
import '../models/NotificationListModel.dart';
class NotificationProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = false;
  }  bool _isButtonLoading = false;
  bool get isButtonLoading => _isButtonLoading;
  setButtonLoading(bool value){
    _isButtonLoading = false;
  }
  List<NotificationGroup> _notificationGroups = [];
  List<NotificationGroup> get groupedNotifications => _notificationGroups;
  bool isNotification = true;
  void updateNotification(bool notificationStatus) {
    isNotification = notificationStatus;
    notifyListeners();
  }
  Future<void> fetchNotifications() async {
    setLoading(true);
    final response = await NotificationRepo().NotificationList();
    if (response != null && response.status == 200) {
      setLoading(false);
      _notificationGroups = response.data.docs;
      log("Successfully Fetch Notification List Response Result => ${response.status} & Response Status => ${response.statusText}");
    } else {
      log("this is response ${response?.status}");
       setLoading(false);
      _notificationGroups = [];
    }
    notifyListeners();
  }
  Future<void> readNotification({String? notificationId = ""}) async {
setLoading(true);

    final response = await NotificationRepo().ReadNotification(notificationId!);



    if (response != null && response.status == 200) {
      setLoading(false);
      fetchNotifications();

      Utils.greentoastMessage(response.message ?? "All Notification Read Successfully");
      log("Successfully Read Notifications => Response Result => ${response.status} & Response Status => ${response.statusText}");
    } else {
       setLoading(false);
       log("Failed to Read Notifications => Response Result => ${response?.status} & Response Status => ${response?.statusText}");

    }

    notifyListeners();
  }
  Future<void> unReadNotification({String? notificationId = ""}) async {
setLoading(true);

    final response = await NotificationRepo().unReadNotification(notificationId!);



    if (response != null && response.status == 200) {
      setLoading(false);
      Utils.greentoastMessage(response.message ??"All Notification Read Successfully");
      fetchNotifications();
      log("Successfully Read All Notification => Response Result => ${response.status} & Response Status => ${response.statusText}");
    } else {
       setLoading(false);
       log("Failed to Read All Notification => Response Result => ${response?.status} & Response Status => ${response?.statusText}");

    }

    notifyListeners();
  }
  Future<void> deleteNotification({String? notificationId = ""}) async {
setLoading(true);

    final response = await NotificationRepo().deleteNotification(notificationId!);



    if (response != null && response.status == 200) {
      setLoading(false);
      Utils.greentoastMessage(response.message ??"Notification Deleted Read Successfully");
      fetchNotifications();
      log("Successfully Read All Notification => Response Result => ${response.status} & Response Status => ${response.statusText}");
    } else {
       setLoading(false);
       log("Failed to Read All Notification => Response Result => ${response?.status} & Response Status => ${response?.statusText}");

    }

    notifyListeners();
  }
  // bool? noti = sp?.getBool(LocalConfig.notiOnOff);
  // bool? get notiValue => sp?.getBool(LocalConfig.notiOnOff);
  // bool? isNotification = notiValue;

  // void updateNotification(bool notificationStatus) {
  //   isNotification = notificationStatus;
  //   notifyListeners();
  // }
  Future<void> turnOnOff() async {
setLoading(true);

    final response = await NotificationRepo().turnOnOff();



    if (response != null && response.status == true) {
      setLoading(false);
      Utils.greentoastMessage(response.message ?? "Notication Status Changed Successfully",);
      if(response.message == "Notification turn on successfully"){
        sp?.putBool(LocalConfig.notiOnOff , true);

      }
      if(response.message == "Notification turn off successfully"){
        sp?.putBool(LocalConfig.notiOnOff , false);
        Utils.greentoastMessage(response.message ?? "Notification turn off successfully");


      }
      log("Successfully Turn on/Off Notification => Response Result => ${response.status} & Response Status => ${response.statusText}");
    } else {
       setLoading(false);
       log("Failed to Turn on/Off Notification => Response Result => ${response?.status} & Response Status => ${response?.statusText}");

    }

    notifyListeners();
  }
}
