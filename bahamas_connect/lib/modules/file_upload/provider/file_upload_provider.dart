import 'dart:io';
import 'package:flutter/material.dart';
import '../../../core/services/repository/fileupload_repo.dart';
import '../file_upload_response.dart';

class FileUploadProvider with ChangeNotifier {
  File? _selectedFile;
  FileUploadResponse? _uploadedFile;

  File? get selectedFile => _selectedFile;
  FileUploadResponse? get uploadedFile => _uploadedFile;

  void setSelectedFile(File file) {
    _selectedFile = file;
    print(file.path);

    notifyListeners();
  }

  void clearSelection() {
    _selectedFile = null;
    _uploadedFile = null;
    notifyListeners();
  }

  Future<void> uploadSelectedFile(String type) async {
    if (_selectedFile == null) return;
    final service = FileUploadService();
    try {
      final result = await service.uploadFile(_selectedFile!, type);
      _uploadedFile = result;
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
}
