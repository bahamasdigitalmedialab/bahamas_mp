import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MyProfileProvider with ChangeNotifier {
  TextEditingController countryCodeController = TextEditingController();
  TextEditingController fullNameCController = TextEditingController();
  TextEditingController bioController = TextEditingController();

  String? areaName;
  List areaNameList = ["Jaipur", "Nagour", "Ajmer"];

  void selectArea(String area) {
    areaName = area;
    notifyListeners();
  }

  bool isNotification = true;
  void updateNotification(bool notificationStatus) {
    isNotification = notificationStatus;
    notifyListeners();
  }

  // image picker handle
  XFile? imagePath;
  XFile? uploadImagePath;
  Future<void> getImageCamera(BuildContext context) async {
    Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      imagePath = image;
      notifyListeners();
    }
  }

  Future<void> getImageGallery(BuildContext context) async {
    Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      imagePath = image;
      debugPrint("image pick >>>>>>>>>>>>>>> $imagePath");
      notifyListeners();
    }
  }

  Future<void> getUploadGallery(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      uploadImagePath = image;
      debugPrint("image pick >>>>>>>>>>>>>>> $imagePath");
      notifyListeners();
    }
  }
  void clearImage() {
    imagePath = null;
    notifyListeners();
  }
}
