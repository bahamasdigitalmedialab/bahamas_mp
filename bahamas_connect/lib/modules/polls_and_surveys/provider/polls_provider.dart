// import 'package:flutter/material.dart';
//
// class PollsProvider extends ChangeNotifier {
//   TextEditingController descriptionController = TextEditingController();
//   int textCount = 0;
//   void descriptionMethodCall() {
//     textCount = descriptionController.text.length;
//     notifyListeners();
//   }
//
//
//   // drop down Que type
//   List questionTypeList = ["Single Select","Multi-Select","Free Text"];
//   String? questionType;
//   void changeQueType(String que){
//     questionType = que;
//     notifyListeners();
//   }
//   // drop down result
//   List resultList = ["After each entry","After the closing date"];
//   String? result;
//   void checkResult(String result1){
//     result = result1;
//     notifyListeners();
//   }
//
//   // create polls screen
//    int optionIndex = 0;
//   void updateOptionIndex(int index){
//     optionIndex = index;
//     notifyListeners();
//   }
//
//   //polls & surveys filer
//   bool isSingleQue = true;
//  void updateQueType(bool type){
//    isSingleQue = type;
//    notifyListeners();
//  }
//
//   List categoryList = ["General Event","MP’s Public Appearance","Project"];
//   String? category;
//   void changeCategory(String categoryS) {
//     category = categoryS;
//     notifyListeners();
//   }
// }
