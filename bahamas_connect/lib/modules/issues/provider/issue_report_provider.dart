import 'dart:developer';

import 'package:bahamas_connect/core/services/repository/issue_repository.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/issues/models/issue_detail_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

import '../../../core/services/repository/event_repository.dart';
import '../../../core/utils/app_date_time_formatter.dart';
import '../../../core/utils/utils.dart';
import '../../event_calender/models/category_model.dart';
import '../models/issue_report_model.dart';

class IssueReportProvider with ChangeNotifier {
  IssueReportModel? _issueReportModel;
  IssueReportModel? _filteredIssueReportModel;
  IssueDetailModel? _issueDetailModel;
  IssueDetailModel? get issueDetailModel => _issueDetailModel;

  bool _isLoading = false;
setLoading(bool value){
  _isLoading = value;
  notifyListeners();
}
  IssueReportModel? get issueReportModel => _issueReportModel;
  IssueReportModel? get filteredIssueReportModel => _filteredIssueReportModel;
  bool get isLoading => _isLoading;
  String selectedIssueId = "";

  XFile? imagePath;
  XFile? uploadImagePath;
  String selectedCategory = "";
  String get SelectedCategory => selectedCategory;
  List<Category> _categories = [];
  List<Category> get categories => _categories;
  List<String> get categoryIds {
    return _categories.map((constituency) => constituency.id).toList();
  }

  List<String> get categoryNames {
    return _categories.map((constituency) => constituency.name).toList();
  }

  Future<void> fetchCategoryList() async {
    final eventRepo = EventRepository();
    setLoading(true);
    final response = await eventRepo.fetchCategoryList();
    if (response != null && response.status) {
      _categories = response.data;
      setLoading(false);
      log("this is constituecies list length ${_categories.length.toString()}");
    }
    setLoading(false);
  }


  setSelectedCategory(String value) {
    print('$value selected');
    selectedCategory = value;

    notifyListeners();
  }

  DateTime filterSelectedDate = DateTime.now();
  setFilterDate(DateTime value) {
    filterSelectedDate = value;
    notifyListeners();
  }

  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController queryController = TextEditingController();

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

  Future<void> getImageCamera(BuildContext context) async {
    Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      imagePath = image;
      notifyListeners();
    }
  }

  String getTimeAgoShort(String? startDate, String? completeDate) {
    if (startDate == null || startDate.isEmpty) return "Unknown";

    try {
      final parsedstartDate = DateTime.parse(startDate);
      final parsedCompleteDate = DateTime.parse(completeDate!);

      final now = DateTime.now();
      final diff = parsedCompleteDate.difference(parsedstartDate);

      if (diff.inDays >= 1) {
        int days = diff.inDays;
        return "$days ${days == 1 ? 'day' : 'days'}";
      } else if (diff.inMinutes >= 60) {
        int hours = diff.inHours;
        return "$hours ${hours == 1 ? 'hour' : 'hours'} ";
      } else {
        int minutes = diff.inMinutes;
        return "$minutes ${minutes == 1 ? 'minute' : 'minutes'} ";
      }
    } catch (e) {
      return "Invalid date";
    }
  }

  Future<void> fetchIssueReports(BuildContext context) async {
    _isLoading = true;
    notifyListeners();

    final result = await IssueRepository().fetchIssueReportedList();

    _isLoading = false;

    if (result != null && result.status == 200) {
      _issueReportModel = result;
      _filteredIssueReportModel = result;
    } else {
      Utils.toastMessage("Failed to load issue reports");
    }
    notifyListeners();
  }

  Future<void> fetchIssueDetail() async {
    _isLoading = true;
    notifyListeners();

    final result = await IssueRepository().fetchIssueDetail(selectedIssueId);

    if (result != null && result.status == 200) {
      _issueDetailModel = result;
      _isLoading = false;
      notifyListeners();
    } else {
      Utils.toastMessage("Failed to load issue reports");
    }
    _isLoading = false;

    notifyListeners();
  }

  Future<void> changeIssueStatus(
    String stage,
  ) async {
    _isLoading = true;
    notifyListeners();
    final description = descriptionController.text;
    final result = await IssueRepository()
        .changeIssueStatus(selectedIssueId, stage, description);

    if (result != null && result.status == 200) {
      Navigator.pop(navKey.currentContext!);
      descriptionController.clear();
      _isLoading = false;
      fetchIssueDetail();
      notifyListeners();
    } else {
      Utils.toastMessage("Error changing issue status");
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> assignIssue(String assigneeId) async {
    _isLoading = true;
    notifyListeners();

    final result =
        await IssueRepository().assignIssue(selectedIssueId, assigneeId);

    if (result != null && result.status == 200) {
      _isLoading = false;
      notifyListeners();
      Utils.greentoastMessage("Issue Assigned");
      Navigator.pop(navKey.currentContext!);
    } else {
      Utils.toastMessage("Error changing issue status");
    }
    _isLoading = false;
    notifyListeners();
  }

  void filterIssues(String query) {
    if (_issueReportModel == null) return;

    if (query.isEmpty) {
      _filteredIssueReportModel = _issueReportModel; // Reset to all issues
    } else {
      final docs = _issueReportModel!.data.docs;

      final filteredList = docs?.where((issue) {
        final idMatch =
            issue.titleId.toLowerCase().contains(query.toLowerCase());
        final titleMatch =
            issue.title.toLowerCase().contains(query.toLowerCase());
        final statusMatch =
            issue.status.toLowerCase().contains(query.toLowerCase());
        final descMatch =
            issue.description.toLowerCase().contains(query.toLowerCase());

        return idMatch || titleMatch || descMatch || statusMatch;
      }).toList();

      _filteredIssueReportModel = IssueReportModel(
        status: _issueReportModel!.status,
        statusText: _issueReportModel!.statusText,
        message: _issueReportModel!.message,
        exeTime: _issueReportModel!.exeTime,
        data: IssueReportData(
          docs: filteredList,
          totalDocs: filteredList!.length,
          limit: _issueReportModel!.data.limit,
          page: _issueReportModel!.data.page,
          totalPages: _issueReportModel!.data.totalPages,
          pagingCounter: _issueReportModel!.data.pagingCounter,
          hasPrevPage: _issueReportModel!.data.hasPrevPage,
          hasNextPage: _issueReportModel!.data.hasNextPage,
          prevPage: _issueReportModel!.data.prevPage,
          nextPage: _issueReportModel!.data.nextPage,
        ),
      );
    }

    notifyListeners();
  }
// clearFilterQuery(){
//   selectedCategory == "";
//   selectedDate == "";
//   notifyListeners();
// }

  void clearFilterQuery() {
    startDate = "";
    endDate = "";
    selectedCategory = "";
    // filterSelectedDate == null; // If you're using this
    filterReports(); // Re-run filtering logic to reset
    notifyListeners();
  }
  String selectedDate = "Select Date";
  DateTime? filterDate;
  String startDate = "";
  String endDate = "";
  setFilterStartEndDate(String start , String end){
    startDate = start;
    endDate= end;
    log("this is filtered start and end date $startDate $endDate");
    notifyListeners();
  }
  setSelectedDate(String value, DateTime date){
    selectedDate = value;
    filterDate = date;
    notifyListeners();
  }
  // void filterReports() {
  //   if (_issueReportModel == null) return;
  //
  //   if (selectedCategory.isEmpty || selectedCategory == "All" && selectedDate == "") {
  //     _filteredIssueReportModel = _issueReportModel; // Reset to all issues
  //   } else {
  //     final docs = _issueReportModel!.data.docs;
  //
  //     final filteredList = docs?.where((issue) {
  //       print(issue.status.toLowerCase());
  //      final date =  changeDateYMD(issue.dateReported);
  //   log("this is date in filter List :$date");
  //       final idMatch = issue.status.toLowerCase().contains(
  //           selectedCategory.toLowerCase() == 'received'
  //               ? "open"
  //               : selectedCategory.toLowerCase());
  //       final dateMatch = date.contains(selectedDate);
  //       return idMatch && dateMatch;
  //     }).toList();
  //
  //     _filteredIssueReportModel = IssueReportModel(
  //       status: _issueReportModel!.status,
  //       statusText: _issueReportModel!.statusText,
  //       message: _issueReportModel!.message,
  //       exeTime: _issueReportModel!.exeTime,
  //       data: IssueReportData(
  //         docs: filteredList,
  //         totalDocs: filteredList!.length,
  //         limit: _issueReportModel!.data.limit,
  //         page: _issueReportModel!.data.page,
  //         totalPages: _issueReportModel!.data.totalPages,
  //         pagingCounter: _issueReportModel!.data.pagingCounter,
  //         hasPrevPage: _issueReportModel!.data.hasPrevPage,
  //         hasNextPage: _issueReportModel!.data.hasNextPage,
  //         prevPage: _issueReportModel!.data.prevPage,
  //         nextPage: _issueReportModel!.data.nextPage,
  //       ),
  //     );
  //   }
  //
  //   notifyListeners();
  // }
  // void filterReports() {
  //   if (_issueReportModel == null) return;
  //
  //   if ((selectedCategory.isEmpty || selectedCategory == "All") && selectedDate == "") {
  //     _filteredIssueReportModel = _issueReportModel; // Reset to all issues
  //   } else {
  //     final docs = _issueReportModel!.data.docs;
  //
  //     final filteredList = docs?.where((issue) {
  //       final date = changeDateYMD(issue.dateReported);
  //       log("this is date in filter List: $date");
  //
  //       final isAllCategory = selectedCategory == "All";
  //       final hasDate = selectedDate.isNotEmpty;
  //
  //       final idMatch = issue.status.toLowerCase().contains(
  //           selectedCategory.toLowerCase() == 'received'
  //               ? "open"
  //               : selectedCategory.toLowerCase()
  //       );
  //
  //       final dateMatch = date.contains(selectedDate);
  //
  //       // NEW: If category is "All" and date is selected → only match date
  //       if (isAllCategory && hasDate) {
  //         return dateMatch;
  //       }
  //
  //       return idMatch && (hasDate ? dateMatch : true); // Apply date if it's not empty
  //     }).toList();
  //
  //     _filteredIssueReportModel = IssueReportModel(
  //       status: _issueReportModel!.status,
  //       statusText: _issueReportModel!.statusText,
  //       message: _issueReportModel!.message,
  //       exeTime: _issueReportModel!.exeTime,
  //       data: IssueReportData(
  //         docs: filteredList,
  //         totalDocs: filteredList!.length,
  //         limit: _issueReportModel!.data.limit,
  //         page: _issueReportModel!.data.page,
  //         totalPages: _issueReportModel!.data.totalPages,
  //         pagingCounter: _issueReportModel!.data.pagingCounter,
  //         hasPrevPage: _issueReportModel!.data.hasPrevPage,
  //         hasNextPage: _issueReportModel!.data.hasNextPage,
  //         prevPage: _issueReportModel!.data.prevPage,
  //         nextPage: _issueReportModel!.data.nextPage,
  //       ),
  //     );
  //   }
  //
  //   notifyListeners();
  // }
  void filterReports() {
    if (_issueReportModel == null) return;

    // Reset to all reports if no filters
    if ((selectedCategory.isEmpty || selectedCategory == "All") &&
        (startDate == "" || startDate == "") &&
        (endDate == '' || endDate == "")) {
      _filteredIssueReportModel = _issueReportModel;
    } else {
      final docs = _issueReportModel!.data.docs;

      final filteredList = docs?.where((issue) {
        final issueDateStr = changeDateYMD(issue.dateReported); // Format: "YYYY-MM-DD"

        // Parse issue date
        final issueDate = DateTime.tryParse(issueDateStr);
        if (issueDate == null) return false;

        final isAllCategory = selectedCategory == "All";
        final hasCategory = selectedCategory.isNotEmpty && selectedCategory != "All";

        final statusMatch = issue.status.toLowerCase().contains(
          selectedCategory.toLowerCase() == 'received'
              ? "open"
              : selectedCategory.toLowerCase(),
        );

        // Date filtering logic
        bool dateMatch = true;

        final selectedStartDate = startDate != "" && startDate.isNotEmpty
            ? DateTime.tryParse(startDate)
            : null;
        final selectedEndDate = endDate != "" && endDate.isNotEmpty
            ? DateTime.tryParse(endDate)
            : null;

        if (selectedStartDate != null || selectedEndDate != null) {
          dateMatch = true;

          if (selectedStartDate != null && issueDate.isBefore(selectedStartDate!)) {
            dateMatch = false;
          }

          if (selectedEndDate != null && issueDate.isAfter(selectedEndDate!)) {
            dateMatch = false;
          }
        }

        // Special case: if category is "All", only check date
        if (isAllCategory) {
          return dateMatch;
        }

        // If category is selected, match both category and date
        return statusMatch && dateMatch;
      }).toList();

      _filteredIssueReportModel = IssueReportModel(
        status: _issueReportModel!.status,
        statusText: _issueReportModel!.statusText,
        message: _issueReportModel!.message,
        exeTime: _issueReportModel!.exeTime,
        data: IssueReportData(
          docs: filteredList,
          totalDocs: filteredList?.length ?? 0,
          limit: _issueReportModel!.data.limit,
          page: _issueReportModel!.data.page,
          totalPages: _issueReportModel!.data.totalPages,
          pagingCounter: _issueReportModel!.data.pagingCounter,
          hasPrevPage: _issueReportModel!.data.hasPrevPage,
          hasNextPage: _issueReportModel!.data.hasNextPage,
          prevPage: _issueReportModel!.data.prevPage,
          nextPage: _issueReportModel!.data.nextPage,
        ),
      );

      notifyListeners();
    }
  }
}
