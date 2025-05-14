import 'package:flutter/material.dart';

class PolicyProvider extends ChangeNotifier {
  TextEditingController policyContentController = TextEditingController();
  policyProviderSS() {
    policyContentController.addListener(() {
      notifyListeners(); // 🔥 This makes the UI update as the text changes
    });
  }

  List categoryList = ["Category 1", "Category 2", "Category 3", "Category 4", "Category 5"];
  String? category;
  void changeCategory(String categoryS) {
    category = categoryS;
    notifyListeners();
  }

  // show calender
  DateTime? selectedDate;
  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      selectedDate = picked;
      notifyListeners();
    }
  }

  int count = 1;
  void add() {
    count++;
    notifyListeners();
  }

  void remove(int index) {
    if (index >= 0) {
      count--;
    }
    notifyListeners();
  }
}
