import 'package:flutter/material.dart';

class PollsProvider extends ChangeNotifier {
  TextEditingController descriptionController = TextEditingController();
  int textCount = 0;
  void descriptionMethodCall() {
    textCount = descriptionController.text.length;
    notifyListeners();
  }


  // drop down Que type
  List questionTypeList = ["Hard","Mediam","Easy"];
  String? questionType;
  void changeQueType(String que){
    questionType = que;
    notifyListeners();
  }
  // drop down result
  List resultList = ["Pass","Fail"];
  String? result;
  void checkResult(String result1){
    result = result1;
    notifyListeners();
  }

  // create polls screen
   int optionIndex = 0;
  void updateOptionIndex(int index){
    optionIndex = index;
    notifyListeners();
  }

  //polls & surveys filer
  bool isSingleQue = true;
 void updateQueType(bool type){
   isSingleQue = type;
   notifyListeners();
 }

  List categoryList = ["Category 1", "Category 2", "Category 3", "Category 4", "Category 5"];
  String? category;
  void changeCategory(String categoryS) {
    category = categoryS;
    notifyListeners();
  }
}
