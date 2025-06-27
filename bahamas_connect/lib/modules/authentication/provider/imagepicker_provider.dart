import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../../core/services/repository/auth_repository.dart';

class ImagePickerProvider extends ChangeNotifier {
  File? _imageFile;
  File? get imageFile => _imageFile;
  setImageFile(File file) {
    _imageFile = file;
  }

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final file = File(pickedFile.path);

      print("📷 Selected file: $file");
      print("📂 File path: ${file.path}");
      setImageFile(file);
      // setState(() {
      //   _imageFile = file;
      // });

      // Call the repository to upload the image
      AuthRepository authRepo = AuthRepository();
      ApiResponse response = await authRepo.updateProfileImage(file);
      response = response;
      // Print full response for debugging
      print("✅ Status: ${response.status}");
      print("📝 Message: ${response.message}");
      notifyListeners();
    } else {
      print('⚠️ No image selected.');
      notifyListeners();
    }
  }

  clearImage() {
    _imageFile = null;
    notifyListeners();
  }
}
