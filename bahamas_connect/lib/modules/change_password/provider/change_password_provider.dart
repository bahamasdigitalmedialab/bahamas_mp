import 'package:flutter/cupertino.dart';

class ChangePasswordProvider with ChangeNotifier {
  TextEditingController currentPassController = TextEditingController();
  TextEditingController newPassController = TextEditingController();
  TextEditingController reEnterNewPassController = TextEditingController();

  bool isCurrentPassStatus = true;
  bool isNewPassStatus = true;
  bool isReEnterNewPassStatus = true;
  changeCurrentPassStatus() {
    isCurrentPassStatus = !isCurrentPassStatus;
    notifyListeners();
  }

  changeNewPassStatus() {
    isNewPassStatus = !isNewPassStatus;
    notifyListeners();
  }

  changeReEnterNewPassStatus() {
    isReEnterNewPassStatus = !isReEnterNewPassStatus;
    notifyListeners();
  }
}
