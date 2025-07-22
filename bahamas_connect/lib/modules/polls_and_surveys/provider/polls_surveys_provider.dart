import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/repository/polls_surveys_repository.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/models/poll_average_model.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/services/network/networkapiServices.dart';
import '../../../core/utils/api_constants.dart';
import '../../../core/utils/utils.dart';
import '../models/pollsSurveyQuestion_model.dart';
import '../models/polls_and_surveys_model.dart';

class PollsAndSurveysProvider with ChangeNotifier {
  TextEditingController descriptionController = TextEditingController();
  final TextEditingController questionController = TextEditingController();
  final TextEditingController optionController = TextEditingController();
  final TextEditingController pollNameController = TextEditingController();
  String pollSurveyId = "";

  String _launchDate = "";
  TextEditingController launchTimePoll = TextEditingController();
  TextEditingController closeTimePoll = TextEditingController();
  String _closingDate = "";

  String get launchDate => _launchDate;
  String get closingDate => _closingDate;

  void setLaunchDate(String value) {
    _launchDate = value;
    notifyListeners();
  }

  void setClosingDate(String value) {
    _closingDate = value;
    notifyListeners();
  }

  valiator() {
    if (pollNameController.text.trim().isEmpty) {
      Utils.toastMessage("Enter Poll Name");
    } else if (descriptionController.text.trim().isEmpty) {
      Utils.toastMessage("Enter A Description");
    } else if (questions.isEmpty) {
      Utils.toastMessage("Please Add At least One Question");
    } else if (_launchDate.isEmpty) {
      Utils.toastMessage("Select A Launching Date");
    } else if (_closingDate.isEmpty) {
      Utils.toastMessage("Select A Closing Date");
    }
    return true;
  }
  bool _showResult = false;
  bool get showResult => _showResult;
  bool _buttonLoading = false;
  bool get buttonLoading => false;
  setShowResult(bool value) {
    _showResult = value;
    notifyListeners();
  }
  int textCount = 0;
  void descriptionMethodCall() {
    textCount = descriptionController.text.length;
    notifyListeners();
  }
  // drop down Que type
  List questionTypeList = ["SingleChoice", "MultipleChoice", "Text"];

  String? questionType;
  void changeQueType(String que) {
    questionType = que;
    notifyListeners();
  }

  // drop down result
  List resultList = ["After Each Entry", "after Closing date"];

  String? selectResult;
  void checkResult(String result1) {
    selectResult = result1;
    notifyListeners();
  }

  // create polls screen
  final Map<String, String> singleSelectAnswers = {};
  final Map<String, List<String>> multiSelectAnswers = {};
  final Map<String, String> textAnswers = {};
// final List<dynamic> singleQuestion = [];
  void updateSingleSelect(String questionId, String index) {
    singleSelectAnswers[questionId] = index;
    notifyListeners();
  }
  // void updateSingleSelect(String questionId, dynamic index) {
// log("this is question id ==> $questionId");
// log("this is question index ==> $index");
//     if(singleSelectAnswers[questionId]?.contains(index) ?? false){
//     singleSelectAnswers[questionId]!.removeAt(index);
//
//     }else{
//
//     singleSelectAnswers[questionId]!.add(index);
//
//     }
//     notifyListeners();
//   }

  void updateMultiSelect(String questionId, String index) {
    if (multiSelectAnswers[questionId] == null) {
      multiSelectAnswers[questionId] = [];
    }

    final list = multiSelectAnswers[questionId]!;
    if (list.contains(index)) {
      list.remove(index);
    } else {
      list.add(index);
    }
    log(list.toString());
    multiSelectAnswers[questionId] = list; // Reassign updated list
    notifyListeners();
  }

  void updateTextAnswer(String questionId, String answer) {
    textAnswers[questionId] = answer;
    notifyListeners();
  }

  List<Map<String, dynamic>> userAns = [];
  getGroupedAns() {
    singleSelectAnswers.forEach((key, value) {
      userAns.removeWhere(
        (element) => element['question_id'] == key,
      );
      userAns.add({
        "question_id": key.toString(),
        "selected_option": [value.toString()]
      });
      notifyListeners();
    });

    multiSelectAnswers.forEach((key, value) {
      userAns.removeWhere(
        (element) => element['question_id'] == key,
      );
      userAns.add({"question_id": key.toString(), "selected_option": value});
      notifyListeners();
    });
    textAnswers.forEach((key, value) {
      userAns.add({"question_id": key, "textResponse": value});
      notifyListeners();
    });
  }

  Map<String, dynamic> get userAnswers {
    final Map<String, dynamic> result = {};

    // Single Choice
    // singleSelectAnswers.forEach((id, index) {
    //   result[id] = {
    //     "question_id": id,
    //     "answer": index,
    //   };
    // });
    //
    // // Multi Choice
    // multiSelectAnswers.forEach((id, indexes) {
    //   result[id] = {
    //     "type": "MultipleChoice",
    //     "answer": indexes,
    //   };
    // });
    //
    // // Text
    // textAnswers.forEach((id, answer) {
    //   result[id] = {
    //     "type": "Text",
    //     "answer": answer,
    //   };
    // });

    return result;
  }

  // List<Map<String, dynamic>> get formattedUserAnswers {
  //   final List<Map<String, dynamic>> result = [];
  //
  //   for (var q in _questions) {
  //     if (singleSelectAnswers.containsKey(q.id)) {
  //       final index = singleSelectAnswers[q.id];
  //       if (index != null && q.options.length > index) {
  //         result.add({
  //           "question_id": q.id,
  //           "selected_option": [q.options[index]],
  //         });
  //       }
  //     } else if (multiSelectAnswers.containsKey(q.id)) {
  //       final indexes = multiSelectAnswers[q.id] ?? [];
  //       final selectedOptions = indexes.map((i) => q.options[i]).toList();
  //
  //       if (selectedOptions.isNotEmpty) {
  //         result.add({
  //           "question_id": q.id,
  //           "selected_option": selectedOptions,
  //         });
  //       }
  //     } else if (textAnswers.containsKey(q.id)) {
  //       final answer = textAnswers[q.id];
  //       if (answer?.isNotEmpty == true) {
  //         result.add({
  //           "question_id": q.id,
  //           "selected_option": [answer!],
  //         });
  //       }
  //     }
  //   }
  //
  //   return result;
  // }
  int optionIndex = 0;
  void updateOptionIndex(int index) {
    optionIndex = index;
    notifyListeners();
  }

  List<int> multiOptionIndex = [];
  void updatemultiIndex(dynamic index) {
    multiOptionIndex.contains(index)
        ? multiOptionIndex.remove(index)
        : multiOptionIndex.add(index);
    notifyListeners();
  }

  //polls & surveys filer
  String isSingleQue = "All";
  void updateQueType(String type) {
    isSingleQue = type;
    filteredPollsSurveys();
    notifyListeners();
  }

  List categoryList = ["General Event", "MP’s Public Appearance", "Project"];
  String? category;
  void changeCategory(String categoryS) {
    category = categoryS;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  int _questionIndex = 1;
  int get questionIndex => _questionIndex;
  resetQuestionIndex() {
    _questionIndex = 1;
    notifyListeners();
  }

  incrementQueIndex() {
    _questionIndex++;
    notifyListeners();
  }

  decrementQueIndex() {
    if (questionIndex > 1) {
      _questionIndex--;
    } else
      return;
    notifyListeners();
  }

  setButtonLoading(bool value) {
    _buttonLoading = value;
    notifyListeners();
  }

  PollsAndSurveysData? _pollsModel;
  PollsAndSurveysData? get pollsModel => _pollsModel;
  PollsAndSurveysModel? _surveysModel;
  PollsAndSurveysModel? get surveysModel => _surveysModel;
  PollsAndSurveysData? _filteredPolls;
  PollsAndSurveysData? get filteredPolls => _filteredPolls;
  PollsAndSurveysData? _filteredSurveys;
  PollsAndSurveysData? get filteredSurveys => _filteredSurveys;

  PollQuestionListModel? _questionsList;
  PollQuestionListModel? get questionsList => _questionsList;
  PollResultModel? _pollsResultList;
  PollResultModel? get pollsResultList => _pollsResultList;

  final Map<String, String?> _validationErrors = {};

  Map<String, String?> get validationErrors => _validationErrors;

  bool get allQuestionsAnswered {
    if (_questionsList == null) return false;

    bool allAnswered = true;

    for (var q in _questionsList!.data.data) {
      _validationErrors[q.id] = null;

      if (q.type == "SingleChoice" && !singleSelectAnswers.containsKey(q.id)) {
        _validationErrors[q.id] = "Please select an option";
        allAnswered = false;
      } else if (q.type == "MultipleChoice" &&
          (!multiSelectAnswers.containsKey(q.id) ||
                  multiSelectAnswers[q.id]!.isEmpty ??
              true)) {
        _validationErrors[q.id] = "Please select at least one option";
        allAnswered = false;
      } else if (q.type == "Text" &&
          (!textAnswers.containsKey(q.id) ||
              textAnswers[q.id]!.trim().isEmpty)) {
        _validationErrors[q.id] = "Please enter your response";
        allAnswered = false;
      }
    }

    notifyListeners();
    return allAnswered;
  }

  String _questionType = "SingleChoice"; // Default


  String get selectedQuestionType => _questionType;
  List<String> get options => _options;
  optionsClear() {
    _options = [];
    _options1 = [];
    notifyListeners();
  }
  List<String> _options = [];
  void setQuestionType(String value) {
    _questionType = value;
    notifyListeners();
  }
  final List<CreatedPollQuestion> _questions = [];
  List<CreatedPollQuestion> get questions => _questions;
  void addQuestion(CreatedPollQuestion question) {
    _questions.add(question);
    log("questions ==> $questions");
    notifyListeners();
  }
  void removeQuestion(String questionId) {
    log("remove question removed");
    _questions.removeWhere(
      (element) => element.id == questionId,
    );

    notifyListeners();
  }
  void addOption(String option) {
    if (option.isNotEmpty && !_options.contains(option)) {
      _options.add(option);
      notifyListeners();
    }
  }
  void removeOption(int index) {
    _options.removeAt(index);
    notifyListeners();
  }


  String _questionType1 = "SingleChoice"; // Default
  List<String> _options1 = [];
  List<String> get options1 => _options1;

  void setQuestionType1(String value) {
    _questionType1 = value;
    notifyListeners();
  }
  final List<Question> _questions1 = [];
  List<Question> get questions1 => _questions1;
  void addQuestion1(Question question) {
    _questions1.add(question);
    log("questions ==> $questions");
    notifyListeners();
  }
  void removeQuestion1(String questionId) {
    log("remove question removed");
    _questions1.removeWhere(
      (element) => element.id == questionId,
    );

    notifyListeners();
  }
  void addOption1(String option) {
    if (option.isNotEmpty && !_options1.contains(option)) {
      _options1.add(option);
      notifyListeners();
    }
  }
  void removeOption1(int index) {
    _options1.removeAt(index);
    notifyListeners();
  }
  // void addOption(String questionId, String option) {
  //   final index = _questions.indexWhere((q) => q.id == questionId);
  //   if (index >= 0 && option.isNotEmpty) {
  //     _questions[index].options.add(option);
  //     notifyListeners();
  //   }
  // }
  //
  // void removeOption(String questionId, int optionIndex) {
  //   final index = _questions.indexWhere((q) => q.id == questionId);
  //   if (index >= 0 && optionIndex < _questions[index].options.length) {
  //     _questions[index].options.removeAt(optionIndex);
  //     notifyListeners();
  //   }
  // }


  void clearOptions() {
    _options.clear();
    _options1.clear();
    pollNameController.text = "";
    pollNameController.clear();
    descriptionController.clear();
    questions.clear();
    // result = "";
    questionController.clear();
    _launchDate = "";
    _closingDate = "";

    log("clearing all data");
    // notifyListeners();
  }

  final Map<String, dynamic> response = {
    "status": 200,
    "statusText": "SUCCESS",
    "message": "Options average calculated for all questions.",
    "data": {
      "6841824b82de19f7f8555d0c": {
        "question_text": "What qualities do you value in a leader?",
        "type": "MultipleChoice",
        "options": {
          "Honesty": 25,
          "Vision": 25,
          "Communication": 50,
          "Experience": 0
        },
        "total_responses": 2
      },
      "6841824a82de19f7f8555d0a": {
        "question_text": "Who is your favorite national leader?",
        "type": "SingleChoice",
        "options": {"Leader A": 100, "Leader B": 0, "Leader C": 0},
        "total_responses": 2
      }
    },
    "exeTime": 13
  };

  // bool buttonLoading = false;
  // setButtonLoading(bool value){
  //   buttonLoading = value;
  //   notifyListeners();
  // }

  Future<void> generateSurveyExcelFromApi(String eventId) async {
    String url = BhamasaApiConstant.pollResultApi + eventId;

    try {
      final token = sp?.getString(LocalConfig.token);
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token",

          // Add auth headers here if required
          // 'Authorization': 'Bearer YOUR_TOKEN',
        },
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        if (responseData['status'] == 200 && responseData['data'] != null) {
          log("generate excel called");

          final excel = Excel.createExcel();
          excel.delete('Sheet1'); // remove default sheet
          final sheet = excel['SurveyData'];

          // Add headers
          sheet.appendRow([
            TextCellValue('Question ID'),
            TextCellValue('Question Text'),
            TextCellValue('Type'),
            TextCellValue('Option'),
            TextCellValue('Percentage'),
            TextCellValue('Total Responses'),
          ]);

          final data = responseData['data'] as Map<String, dynamic>;

          data.forEach((questionId, question) {
            final questionText = question['question_text'];
            final type = question['type'];
            final totalResponses = question['total_responses'];
            final options = question['options'] as Map<String, dynamic>;

            options.forEach((option, percentage) {
              sheet.appendRow([
                TextCellValue(questionId),
                TextCellValue(questionText),
                TextCellValue(type),
                TextCellValue(option),
                TextCellValue(percentage.toString()),
                TextCellValue(totalResponses.toString()),
              ]);
            });
          });

          final dir = await getApplicationDocumentsDirectory();
          final filePath = '${dir.path}/survey_report_${DateTime.now().millisecondsSinceEpoch}.xlsx';

          final fileBytes = excel.encode();

          if (fileBytes != null) {
            final file = File(filePath)
              ..createSync(recursive: true)
              ..writeAsBytesSync(fileBytes);

            log("Excel saved at: $filePath");

            ScaffoldMessenger.of(navKey.currentContext!).showSnackBar(
              SnackBar(
                content: Text("Excel file saved successfully"),
                action: SnackBarAction(
                  label: "Open",
                  onPressed: () {
                    OpenFile.open(filePath);
                  },
                ),
                duration: Duration(seconds: 5),
              ),
            );
          } else {
            throw Exception("Failed to encode Excel.");
          }
        } else {
          log("Invalid API data structure.");
          ScaffoldMessenger.of(navKey.currentContext!).showSnackBar(
            SnackBar(content: Text("No data available to export.")),
          );
        }
      } else {
        log("API call failed with status: ${response.statusCode}");
        ScaffoldMessenger.of(navKey.currentContext!).showSnackBar(
          SnackBar(content: Text("Failed to fetch survey data")),
        );
      }
    } catch (e) {
      log("Exception during Excel generation: $e");
      ScaffoldMessenger.of(navKey.currentContext!).showSnackBar(
        SnackBar(content: Text("Something went wrong. Try again.")),
      );
    }
  }
  Future<void> generateExcelFromJson() async {
    log("generate excel called");

    final excel = Excel.createExcel(); // Automatically creates Sheet1
    final sheet = excel['SurveyData']; // Creates or gets 'SurveyData' sheet

    // Add headers
    sheet.appendRow([
      TextCellValue('Question ID'),
      TextCellValue('Question Text'),
      TextCellValue('Type'),
      TextCellValue('Option'),
      TextCellValue('Percentage'),
      TextCellValue('Total Responses'),
    ]);

    final data = response['data'] as Map<String, dynamic>;

    // final data = docs['data'];
    data.forEach((questionId, question) {
      final questionText = question['question_text'];
      final type = question['type'];
      final totalResponses = question['total_responses'];
      final options = question['options'] as Map<String, dynamic>;

      options.forEach((option, percentage) {
        sheet.appendRow([
          TextCellValue(questionId),
          TextCellValue(questionText),
          TextCellValue(type),
          TextCellValue(option),
          TextCellValue(percentage.toString()),
          TextCellValue(totalResponses.toString())
        ]);
      });
    });

    // Save Excel file
    final dir = await getApplicationDocumentsDirectory();
    final filePath = '${dir.path}/survey_report${DateTime.now().microsecond}.xlsx';

    final fileBytes = excel.encode();

    if (fileBytes != null) {
      final file = File(filePath)
        ..createSync(recursive: true)
        ..writeAsBytesSync(fileBytes);
      print("Excel saved at: $filePath");

      // Show snackbar with action
      ScaffoldMessenger.of(navKey.currentState!.context).showSnackBar(
        SnackBar(
          content: Text("Excel file saved successfully"),
          action: SnackBarAction(
            label: "Open",
            onPressed: () {
              OpenFile.open(filePath); // Opens file using open_file package
            },
          ),
          duration: const Duration(seconds: 5),
        ),
      );
    } else {
      print("Failed to encode Excel file.");
      ScaffoldMessenger.of(navKey.currentState!.context).showSnackBar(
        SnackBar(content: Text("Failed to generate Excel file")),
      );
    }
  }

// void filterPolls() async {
//  final allPolls = _pollsModel;
//  PollsAndSurveysData? filteredPoll;
//  filteredPoll.docs.where((element) => element.,)
//
//   }
  void filteredPollsSurveys() {
    if (isSingleQue == "All") {
      _filteredPolls = _pollsModel;
      _filteredSurveys = _surveysModel?.data;
    }
    if (isSingleQue == "Single") {
      List<PollOrSurvey> pollsList = _pollsModel?.docs
              .where(
                (element) => element.filtered_questions == 1,
              )
              .toList() ??
          [];
      List<PollOrSurvey> surveyList = _surveysModel?.data?.docs
              .where(
                (element) => element.filtered_questions == 1,
              )
              .toList() ??
          [];

      _filteredPolls = PollsAndSurveysData(
        docs: pollsList,
        hasNextPage: _pollsModel!.hasNextPage,
        hasPrevPage: _pollsModel!.hasPrevPage,
        limit: _pollsModel!.limit,
        page: _pollsModel!.page,
        pagingCounter: _pollsModel!.pagingCounter,
        totalDocs: _pollsModel!.totalDocs,
        totalPages: _pollsModel!.totalPages,
        nextPage: _pollsModel!.nextPage,
        prevPage: _pollsModel!.prevPage,
      );
      _filteredSurveys = PollsAndSurveysData(
        docs: surveyList,
        hasNextPage: _surveysModel!.data?.hasNextPage ?? false,
        hasPrevPage: _surveysModel?.data?.hasPrevPage ?? false,
        limit: _surveysModel?.data?.limit ?? 10,
        page: _surveysModel?.data?.page ?? 1,
        pagingCounter: _surveysModel?.data?.pagingCounter ?? 2,
        totalDocs: _surveysModel?.data?.totalDocs ?? 5,
        totalPages: _surveysModel?.data?.totalPages ?? 2,
        nextPage: _surveysModel?.data?.nextPage ?? 1,
        prevPage: _surveysModel?.data?.prevPage ?? 2,
      );
      notifyListeners();
    }
    if (isSingleQue == "Multi") {
      List<PollOrSurvey> pollsList = _pollsModel?.docs
              .where(
                (element) => element.filtered_questions > 1,
              )
              .toList() ??
          [];
      List<PollOrSurvey> surveyList = _surveysModel?.data?.docs
              .where(
                (element) => element.filtered_questions > 1,
              )
              .toList() ??
          [];

      _filteredPolls = PollsAndSurveysData(
        docs: pollsList,
        hasNextPage: _pollsModel!.hasNextPage,
        hasPrevPage: _pollsModel!.hasPrevPage,
        limit: _pollsModel!.limit,
        page: _pollsModel!.page,
        pagingCounter: _pollsModel!.pagingCounter,
        totalDocs: _pollsModel!.totalDocs,
        totalPages: _pollsModel!.totalPages,
        nextPage: _pollsModel!.nextPage,
        prevPage: _pollsModel!.prevPage,
      );
      _filteredSurveys = PollsAndSurveysData(
        docs: surveyList,
        hasNextPage: _surveysModel!.data?.hasNextPage ?? false,
        hasPrevPage: _surveysModel?.data?.hasPrevPage ?? false,
        limit: _surveysModel?.data?.limit ?? 10,
        page: _surveysModel?.data?.page ?? 1,
        pagingCounter: _surveysModel?.data?.pagingCounter ?? 2,
        totalDocs: _surveysModel?.data?.totalDocs ?? 5,
        totalPages: _surveysModel?.data?.totalPages ?? 2,
        nextPage: _surveysModel?.data?.nextPage ?? 1,
        prevPage: _surveysModel?.data?.prevPage ?? 2,
      );

      notifyListeners();
    }

    notifyListeners();
  }

  Future<void> fetchPolls() async {
    updateQueType('All');

    setLoading(true);
    isSingleQue == "All";
    notifyListeners();
    final result = await PollsRepository().fetchPollsAndSurveysList("Polls");
    log("fetch polls status code : ${result?.status}");
    if (result != null && result.status == 200) {
      _pollsModel = result.data;
      // _filteredPolls = _pollsModel;
      _filteredPolls = result.data;
      setLoading(false);
      notifyListeners();
    } else {
      Utils.toastMessage("Failed to load polls & surveys");
      setLoading(false);
    }
    notifyListeners();
  }
  Future<void> fetchSurveys() async {
    setLoading(true);
    isSingleQue == "All";
    notifyListeners();
    final result = await PollsRepository().fetchPollsAndSurveysList("Survey");
    if (result != null && result.status == 200) {
      _surveysModel = result;
      _filteredSurveys = _surveysModel?.data;
      notifyListeners();
      setLoading(false);
    } else {
      Utils.toastMessage("Failed to load polls & surveys");
      setLoading(false);
    }
    notifyListeners();
  }
  Future<void> submitQnaResponse(String pollSurveyId) async {
    setButtonLoading(true);
    getGroupedAns();
    final answers = userAns;
    log("this is answer Response ==> $answers");
    final result =
        await PollsRepository().submitQnaResponse(pollSurveyId, answers);
    if (result != null && result.status == 200) {
      setButtonLoading(false);
      Utils.greentoastMessage("successfully Submitted Response");
      multiSelectAnswers.clear();
      singleSelectAnswers.clear();
      textAnswers.clear();
      userAns.clear();
      notifyListeners();
      // Navigator.pushNamed(navKey.currentContext!, AppRoutes.pollsDownloadScreen);
      // _questionsList = result;
    } else if (result?.status == 500 &&
        result?.statusText == "_a.equals is not a function") {
      Utils.toastMessage("All Ready Submitted The Poll");
      setButtonLoading(false);
    } else {
      Utils.toastMessage("Failed to Submit Poll");
      setButtonLoading(false);
    }
    notifyListeners();
  }

  Future<void> fetchPollResult(String pollSurveyId) async {
    setLoading(true);
    final result = await PollsRepository().fetchPollResult(pollSurveyId);
    if (result != null && result.status == 200) {
      setLoading(false);
      _pollsResultList = result;
      log(_pollsResultList!.toJson().toString());
      // notifyListeners();
    } else {
      Utils.toastMessage("Failed to load Poll/Survey Result");
      setLoading(false);
    }
    notifyListeners();
  }
  Future<void> fetchPollSurveyQuestion(String pollSurveyId) async {
    setLoading(true);
    final result =
        await PollsRepository().fetchPollSurveyQuestion(pollSurveyId);
    if (result != null && result.status == 200) {
      setLoading(false);
      _questionsList = result;
    } else {
      Utils.toastMessage("Failed to load Poll/Survey Question");
      setLoading(false);
    }
    notifyListeners();
  }
  Future<void> deletePollSurvey(String pollSurveyId) async {
    setButtonLoading(true);
    final result = await PollsRepository().deletePollAndSurvey(pollSurveyId);
    if (result != null && result.status == 200) {
      fetchSurveys();
      fetchPolls();
      setButtonLoading(false);
      Utils.greentoastMessage("Successfully Deleted Poll/Survey");
    } else {
      Utils.toastMessage("Failed to Deleted polls/surveys");
      setButtonLoading(false);
    }
    notifyListeners();
  }
  Future<void> createPoll(String type) async {
    // if (pollNameController.text.isEmpty) {
    //   Utils.toastMessage("Please enter poll title");
    //   return;
    // }
    // if (descriptionController.text.isEmpty) {
    //   Utils.toastMessage("Please enter poll description");
    //   return;
    // }
    // if (launchDate.isEmpty ||closingDate.isEmpty) {
    //   Utils.toastMessage("Please select both dates");
    //   return;
    // }
    if (questionType?.isEmpty ?? true) {
      Utils.toastMessage("Please Select Question Type");
    } else if (questions.isEmpty) {
      Utils.toastMessage("Please add at least one question");
      return;
    } else if (closingDate.isEmpty && launchDate.isEmpty) {
      Utils.toastMessage("Select Launching And Closing Time");
      return;
    } else if (selectResult == null) {
      Utils.toastMessage("Select when to show result.");
      return;
    } else {
      setButtonLoading(true);
      Map<String, dynamic> toJson() {
        return {
          "title": pollNameController.text,
          "description": descriptionController.text,
          "type": _questionType,
          "start_date": _launchDate,
          "end_date": _closingDate,
          "show_results": selectResult,
          "questions": _questions.map((q) => q.toJson()).toList(),
        };
      }
      final Map<String, dynamic> data = {
        "title": pollNameController.text,
        "description": descriptionController.text,
        "type": type,
        "start_date": _launchDate,
        "end_date": _closingDate,
        "show_results": selectResult,
        "questions": _questions.map((q) => q.toJson()).toList(),
      };
      final body = toJson();
      final result = await PollsRepository().createNewPoll(data);
      if (result != null && result.status == 200) {
        fetchSurveys();
        fetchPolls();
        setButtonLoading(false);
        Utils.greentoastMessage(result.message);
        Navigator.pop(navKey.currentContext!);
      } else {
        Utils.toastMessage("Failed to Create Poll");
        setButtonLoading(false);
      }
      notifyListeners();
    }
  }
  Future<void> editPollSurvey(String id) async {
    setButtonLoading(true);
    if (pollNameController.text.isEmpty) {
      Utils.toastMessage("Please enter poll title");
      return;
    } else if (descriptionController.text.isEmpty) {
      Utils.toastMessage("Please enter poll description");
      return;
    } else if (launchDate.isEmpty || closingDate.isEmpty) {
      Utils.toastMessage("Please select both dates");
      return;
    }
    // else if (questions.isEmpty) {
    //   Utils.toastMessage("Please add at least one question");
    //   return;
    // }
    else {
      final Map<String, dynamic> data = {
        "title": pollNameController.text,
        "description": descriptionController.text,
        "type": "Polls",
        "start_date": _launchDate,
        "end_date": _closingDate,
        "show_results": selectResult,
        "questions": _questions1.map((q) => q.toJson()).toList(),
      };
      final result = await PollsRepository().editPollSurvey(data, id);
      if (result != null && result.status == 200) {
        fetchSurveys();
        fetchPolls();
        setButtonLoading(false);
        Utils.greentoastMessage("Successfully Edited Poll-Survey");
      } else {
        setButtonLoading(false);
        Utils.toastMessage("Failed to Edited Poll-Survey");
      }
      notifyListeners();
    }
  }

  Future<void> changeStatusPollSurvey(String pollSurveyId) async {
    setButtonLoading(true);
    final result =
        await PollsRepository().changeStatusPollAndSurvey(pollSurveyId);
    if (result?.status == 200 ||
        result?.message == "Content list get successfully") {
      fetchPolls();
      fetchSurveys();
      setButtonLoading(false);
      Utils.greentoastMessage("Successfully Changed Status of Poll/Survey");
    } else {
      setButtonLoading(false);
      Utils.toastMessage("Failed to Change Status of polls/surveys");
    }

    notifyListeners();
  }
}

class CreatedPollQuestion {
  String id;
  final String text;
  final String type; // "SingleChoice", "MultipleChoice", "FreeText"
  final List<String> options;

  CreatedPollQuestion({
    required this.id,
    required this.text,
    required this.type,
    this.options = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'type': type,
      'options': options,
    };
  }
}
