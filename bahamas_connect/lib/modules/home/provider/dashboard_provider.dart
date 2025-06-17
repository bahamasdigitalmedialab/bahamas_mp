import 'package:flutter/material.dart';

class DashboardProvider extends ChangeNotifier {
  int selectedIndex = 0;
  void onItemTapped(int index) {
    selectedIndex = index;
    notifyListeners();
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
