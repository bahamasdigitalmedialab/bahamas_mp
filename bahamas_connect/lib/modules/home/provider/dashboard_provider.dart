import 'package:flutter/material.dart';

import '../../../core/services/local/local_config.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';

class DashboardProvider extends ChangeNotifier {
  int selectedIndex = 0;
  void onItemTapped(int index) {
    final roles = sp?.getStringList(LocalConfig.roles);

    if(index == 0){
      selectedIndex = index;
      notifyListeners();
    }else if(index ==1 && roles!.contains("Team Manager")) {
      selectedIndex = index;
    notifyListeners();
    }else if (index ==2 && roles!.contains("Message Access")){
    selectedIndex = index;
    notifyListeners();
    }else {
      Utils.toastMessage("You Are Not Authorized");
    // selectedIndex = index;
    // notifyListeners();
    }
  }
setSelectedIndex(int value){
    selectedIndex = value;
    notifyListeners();
}
  // Home Provider

  DateTime selectedDate = DateTime.now();

  final List<Event> events = [
    Event(
      title: 'Public Meeting',
      timeLabel: '08:00:08 AM',
      slot: TimeOfDay(hour: 8, minute: 0),
    ),
    Event(
      title: 'Flag Hoisting',
      timeLabel: '09:00:08 AM',
      slot: TimeOfDay(hour: 10, minute: 0),
    ),
  ];
}

class Event {
  final String title;
  final String timeLabel;
  final TimeOfDay slot;

  Event({
    required this.title,
    required this.timeLabel,
    required this.slot,
  });
}
