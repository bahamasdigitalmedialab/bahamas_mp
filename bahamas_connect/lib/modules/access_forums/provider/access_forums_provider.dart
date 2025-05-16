import 'package:flutter/cupertino.dart';

class AccessForumsProvider extends ChangeNotifier {
  bool isTextFieldStatus = false;
  void openTextField(bool value) {
    isTextFieldStatus = value;
    notifyListeners();
  }

  bool? isSelected;
  void changeEdit(bool value){
    isSelected = value;
    notifyListeners();
  }
}
