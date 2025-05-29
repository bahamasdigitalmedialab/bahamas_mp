import 'package:flutter/cupertino.dart';

class CalenderProvider extends ChangeNotifier {
   DateTime selectedDate = DateTime.now();

  void setDate(DateTime value){
    selectedDate = value;
    notifyListeners();

  }
}