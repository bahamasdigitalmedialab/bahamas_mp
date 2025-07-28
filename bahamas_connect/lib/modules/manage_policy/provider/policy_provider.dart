import 'dart:convert' show json;
import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/repository/auth_repository.dart';
import 'package:bahamas_connect/core/services/repository/policy_repository.dart';
import 'package:bahamas_connect/core/utils/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:omni_datetime_picker/omni_datetime_picker.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/utils/utils.dart';
import '../../../main.dart';
import '../models/policydetail_model.dart';
import '../models/policylist_model.dart';

class PolicyProvider extends ChangeNotifier {

  List<PolicyItem?> _policyList = [];
  List<PolicyItem?> get policyList => _policyList;
  List<PolicyItem?> _filteredList = [];
  List<PolicyItem?> get filteredList => _filteredList;
  PolicyDetailData? _policyDetails;
  PolicyDetailData? get policyDetails => _policyDetails;

  TextEditingController policyContentController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController contentController = TextEditingController();
  List<String> categoryTags = [];
  String? _imageUrl;
  File? _imageFile;
  File? get imageFile => _imageFile;
  String? get imageUrl => _imageUrl;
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
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(BhamasaApiConstant.uploadImage),
      );

      // Add headers
      request.headers.addAll({
        "Content-Type": "multipart/form-data",
        "Connection": "Keep-Alive",
      });

      // Add the image file
      request.files.add(await http.MultipartFile.fromPath(
        'file', // should match API's expected field name
        file.path,
      ));

      // Add the 'type' field (if needed)
      request.fields['type'] = 'image';

      // Send request
      final response = await request.send();
      final responseData = await response.stream.bytesToString();
      if (response.statusCode == 200) {
        final jsonRes = json.decode(responseData);

        // ✅ Extract image URL from result array
        _imageUrl = (jsonRes['result'] as List).isNotEmpty
            ? jsonRes['result'][0]
            : null;
        print(_imageUrl);
        notifyListeners();
      }
      notifyListeners();
    } else {
      print('⚠️ No image selected.');
      notifyListeners();
    }
  }

  clearImage() {
    _imageFile = null;
    _imageUrl = null;
    notifyListeners();
  }

  policyProviderSS() {
    policyContentController.addListener(() {
      notifyListeners(); // 🔥 This makes the UI update as the text changes
    });
  }

  String isSingleQue = "";
  void updateQueType(String type) {
    isSingleQue = type;
    filterPolicy(type);
    notifyListeners();
  }

  void filterPolicy(String value) {
    if (value == "All") {
      _filteredList = _policyList;
      notifyListeners();
    } else {
      final allPolicy = _policyList;
      _filteredList = allPolicy.where(
        (element) {
          if (value == "Archived") {
            final data = element?.status.contains("Archived");
            return data!;
          } else {
            final data = element?.status.contains("Published");
            return data!;
          }
        },
      ).toList();
    }
    notifyListeners();
  }

  final List<String> categoryList = [
    "News",
    "Article",
    "Privacy",
    "Policy",
  ];
  String? category;
  void changeCategory(String categoryS) {
    category = categoryS;
    notifyListeners();
  }
  // show calender
  DateTime? selectedDate;
  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showOmniDateTimePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      debugPrint("this is SelectedDate ==> $selectedDate");
      debugPrint("this is SelectedDate ==> ${DateTime.now().toString()}");
      selectedDate = picked;
      notifyListeners();
    }
  }
  int count = 0;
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

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading = value;
  }

  bool _isButtonLoading = false;
  bool get isButtonLoading => _isButtonLoading;
  setButtonLoading(bool value) {
    _isLoading = value;
  }

  Future<Directory?> getOrCreateDownloadSubdirectory() async {
    Directory? baseDir;
    try {
      if (Platform.isAndroid) {
        if (!await Permission.manageExternalStorage.request().isGranted) {
          return null;
        }
        baseDir = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        baseDir = await getApplicationDocumentsDirectory();
      }
      if (baseDir == null) return null;
      final Directory targetDir = Directory(baseDir.path);
      if (!await targetDir.exists()) {
        await targetDir.create(recursive: true);
      } else {}

      return targetDir;
    } catch (e) {
      return null;
    }
  }

  Future<void> downloadImage(BuildContext context, String imageUrl) async {
    final status = await Utils.requestStoragePermission();
    if (status.isGranted) {
      try {
        final response = await http.get(Uri.parse(imageUrl));
        if (response.statusCode != 200) {
          throw Exception("Failed to load image");
        }
        final dirc = await getOrCreateDownloadSubdirectory();
        final filePath = '${dirc!.path}/${imageUrl.split('/').last}';
        print(filePath);
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);

        Utils.actionSnackBar(
            "file Downloaded",
            SnackBarAction(
              label: "Open",
              onPressed: () {
                OpenFile.open(filePath); // Opens file using open_file package
              },
            ),
            navKey.currentContext!);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to start download")),
        );
      }
    } else if (status.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Storage permission denied")),
      );
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Please grant storage permission from settings")),
      );
    }
  }

  Future<void> downloadAndSaveImage(String url) async {
    setButtonLoading(true);
    final response = await http.get(Uri.parse(url));
    final documentDirectory = await getApplicationDocumentsDirectory();
    final localPath = '${documentDirectory.path}/youth-plan.png';

    final file = File(localPath);
    await file.writeAsBytes(response.bodyBytes);
    if (response.statusCode == 200) {
      setButtonLoading(false);
      if (localPath.isNotEmpty) {
        Utils.actionSnackBar(
            "file Downloaded",
            SnackBarAction(
              label: "Open",
              onPressed: () {
                OpenFile.open(localPath); // Opens file using open_file package
              },
            ),
            navKey.currentContext!);
      } else {
        Utils.snackBar("File Not Downloaded", navKey.currentContext!);
      }
      notifyListeners();
    } else {
      Utils.toastMessage("Error Download File");
    }

    notifyListeners();
  }

  Future<void> fetchPolicyList() async {
    setLoading(true);
    final response = await PolicyRepo().fetchPolicyList();
    log("fetch policy response code ==> ${response?.statusText}");
    if (response != null && response.status == 200) {
      _policyList = response.data.docs;
      _filteredList = _policyList;
      setLoading(false);
      notifyListeners();
      log("Successfully Fetched Policy List ${policyList.length}");
    } else {
      Utils.toastMessage("Failed to Load Policy List");
      log("failed to Fetched Policy List");
      setLoading(false);
    }
    notifyListeners();
  }

  Future<void> fetchPolicyDetail(String policyId) async {
    setLoading(true);
    final response = await PolicyRepo().fetchPolicyDetail(policyId);
    if (response != null && response.status == 200) {
      setLoading(false);
      _policyDetails = response.data;
      titleController.text = response.data.title;
      descriptionController.text = response.data.description;
      print(response.data.attachment);
      _imageUrl = response.data.attachment;
      _imageFile = null;
      selectedDate = DateTime.tryParse(response.data.effectiveDate);

      contentController.text = response.data.content;
      titleController.text = response.data.title;
      categoryTags = response.data.categoryTags;
      notifyListeners();
      // selectedDate = DateTime.parse(response.data.effectiveDate);
      log("Successfully Fetched Policy Details");
    } else {
      Utils.toastMessage("Failed to Load Policy Details");
      log("failed to Fetched Policy Details");
    }
  }

  Future<void> changeStatus(String policyId) async {
    setButtonLoading(true);
    final response = await PolicyRepo().changePolicyStatus(policyId);
    if (response != null && response.status == 200) {
      setButtonLoading(false);
      Utils.greentoastMessage(
          response.message ?? "Policy Status Changed Successfully");
      fetchPolicyList();
      log("Successfully Changed Policy Status");
    } else {
      Utils.toastMessage("Failed to Change Policy Status");
      log("failed to Change Policy Status");
    }
    setButtonLoading(false);
  }

  Future<void> editPolicy(String policyId) async {
    if (categoryTags.isEmpty) {
      Utils.toastMessage("Please Select Category Tags");
    } else if (selectedDate == null) {
      Utils.toastMessage("Please Select Effective Date");
    } else {
      log("this is selected Date $selectedDate");
      setButtonLoading(true);
      final Map<String, dynamic> data = {
        "title": titleController.text.trim(),
        "description": descriptionController.text.trim(),
        "attachment": _imageUrl,
        "content": contentController.text.trim(),
        "category_tags": categoryTags,
        "effective_date": selectedDate.toString(),
      };

      final response = await PolicyRepo().editPolicy(data, policyId);
      if (response != null && response.status == 200) {
        setButtonLoading(false);
        Utils.greentoastMessage(
            response.message ?? "Policy Updated successfully");
        log("Successfully Updated Policy");
        Navigator.pop(navKey.currentContext!);
        disponseValue();
      } else {
        Utils.toastMessage("Failed to Update Policy");
        log("failed to Update Policy");
        setButtonLoading(false);
      }
    }
  }

  Future<void> createPolicy(imageurl) async {
    setButtonLoading(true);
    if (categoryTags.isEmpty) {
      setButtonLoading(false);
      Utils.toastMessage("Please Select Category Tags");
    } else if (selectedDate == null) {
      setButtonLoading(false);
      Utils.toastMessage("Please Select Effective Date");
    } else {
      final Map<String, dynamic> data = {
        "title": titleController.text.trim(),
        "description": descriptionController.text.trim(),
        "content": policyContentController.text.trim(),
        "attachment": imageurl,
        "category_tags": categoryTags,
        "effective_date": selectedDate.toString(),
      };
      final data1 = PolicyModel(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        content: contentController.text.trim(),
        categorytags: categoryTags,
        effectivedate: selectedDate.toString(),
      );

      final response = await PolicyRepo().createPolicy(
        data,
      );
      if (response != null && response.status == 200) {
        setButtonLoading(false);
        disponseValue();
        Utils.greentoastMessage(
            response.message ?? "Policy created successfully");
        log("Successfully Created New Policy");
        Navigator.pop(navKey.currentContext!, AppRoutes.managePolicyScreen);
      } else {
        setButtonLoading(false);
        Utils.toastMessage("Failed to Create New Policy");
        log("failed to Create New Policy");
      }
    }
  }

  disponseValue() async {
    titleController = TextEditingController();
    policyContentController = TextEditingController();
    descriptionController = TextEditingController();
    selectedDate = null;
    _imageUrl = null;
    clearImage();
    categoryTags.clear();
    notifyListeners();
  }
}
