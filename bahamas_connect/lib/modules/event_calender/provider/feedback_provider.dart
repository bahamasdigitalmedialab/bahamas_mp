import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../core/routes/routes.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/services/repository/event_repository.dart';
import '../../../core/utils/api_constants.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';
import '../models/feedbackCreate_model.dart';
import '../models/feedback_question_model.dart';

class FeedbackProvider with ChangeNotifier {
  final TextEditingController questionController = TextEditingController();
  final TextEditingController optionController = TextEditingController();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }
  bool _isButtonLoading = false;
  bool get isButtonLoading => _isButtonLoading;
  setButtonLoading(bool value){
    _isButtonLoading = value;
    notifyListeners();
  }


  final List<FeedbackQuestionModel> _questions = [];
  late String _currentQuestion = "";
  late String _currentType = "single_choice";
  final List<String> _currentOptions = [];
  String get currentQuestion => _currentQuestion;
  String get currentType => _currentType;
  List<String> get currentOptions => _currentOptions;
  List<FeedbackQuestionModel> get questions => _questions;
  bool get hasQuestions => _questions.isNotEmpty;
  int get totalQuestions => _questions.length;


  FeedbackListModel? _completeFeedbackList;
  FeedbackListModel? get completeFeedbackList => _completeFeedbackList;

  void setQuestion(String value) {
    final option = questionController.text;

    if (option.isNotEmpty) {
      _currentQuestion = value;

      notifyListeners();
    }

    notifyListeners();
  }
  void setType(String value) {
    _currentType = value;
    notifyListeners();
  }
  void addOption() {
    final option = optionController.text;
    if (option.isNotEmpty) {
      _currentOptions.add(option);
      _questions.clear();
      optionController.clear();
      notifyListeners();
    }
  }
  void removeOption(int index) {
    _currentOptions.removeAt(index);
    notifyListeners();
  }
  void resetCurrentForm() {
    _currentQuestion = "";
    _currentOptions.clear();
   FocusManager.instance.primaryFocus?.unfocus();
    notifyListeners();
  }
  void resetQuestions() {
    questionController.clear();
    questions.clear();
    notifyListeners();
  }
  void addQuestionToList() {
    log("current quetion ==> $_currentQuestion");
    if (_currentQuestion.isEmpty) return;

    if ((_currentType == "single_choice" || _currentType == "multi_choice") &&
        _currentOptions.length < 2) return;

    final question = FeedbackQuestionModel(
      question: _currentQuestion,
      type: _currentType,
      options: [..._currentOptions],
    );

    _questions.add(question);
    resetCurrentForm();
    notifyListeners();
  }
  void clearAllQuestions() {
    _questions.clear();
    notifyListeners();
  }
  Map<dynamic, dynamic> userAnswers = {};
  Map<String, int?> selectedIndexes = {}; // For UI
  Map<String, String> selectedValues = {}; // For submission
  Future<void> submitFeedback(
      String eventId) async {
    final eventRepo = EventRepository();

    if (userAnswers.isEmpty) {
    Utils.toastMessage("Please Answer All Questions");
      return;
    }
else{
  setLoading(true);

      // _isLoading = true;
      // notifyListeners();
      try {

        final url = Uri.parse(BhamasaApiConstant.submitEventFeedBack + eventId);  // Replace with your actual URL
        final headers = {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
        };
        // Build the payload as per required structure
        final List<Map<String, dynamic>> answers = [];

        _completeFeedbackList?.data?.data1?.first.qna?.forEach((qna) {
          final questionId = qna.sId;
          final answer = userAnswers[questionId];

          if (answer == null) return; // skip unanswered questions

          dynamic? questionType;
          if (qna.type == "single_choice" || qna.type == "yes_no") {
            questionType = answer.toString();
          } else if (qna.type == "multi_choice" && answer is List<dynamic>) {
            final options = qna.option ?? [];
            final selectedOptions =
            answer.map((index) => options[index]).toList();
            questionType = selectedOptions; // will be List<String>
          } else if (qna.type == "text") {
            questionType = answer.toString();
          }

          answers.add({
            "question_id": questionId,
            "answer": questionType,
          });
        });

        final body = jsonEncode({
          // "event_id": eventId,
          "answers": answers,
        });

        final response = await eventRepo.submitFeedBack(eventId, body);
log("this is response provider ==> ${response?.statusText}");
        if (response?.status == 200) {
          // Successfully submitted
          setLoading(false);
          Utils.greentoastMessage("SuccessFully Submitted FeedBack");
          Navigator.popAndPushNamed(navKey.currentContext!, AppRoutes.eventCalender);
          print("Feedback submitted successfully");
        } else {
          // Utils.toastMessage(response!.statusText);
          // setLoading(false);

          print("Failed to submit feedback: ${response?.statusText}");
        }
      } catch (e) {
        print("Error submitting feedback: $e");
      } finally {
        setLoading(false);
notifyListeners();
      }
    }
  }
  Future<void> getFeedback(String eventId) async {
    final eventRepo = EventRepository();

    setLoading(true);

    final response = await eventRepo.getFeedback(eventId);
    log("response code feedback ==> ${response?.status}");
    if(response?.status == 200){
      setLoading(false);
      log("this is response :- ${response?.toJson().toString()}");
      _completeFeedbackList = response;
      log(_completeFeedbackList!.toJson().toString());
      notifyListeners();
      // Navigator.pushNamed(navKey.currentContext!, AppRoutes.eventCalender);
    } else{
      log("Failed to fetch feedback. Response: ${response?.toJson()}");
    }
    setLoading(false);
notifyListeners();
  }
  Future<void> createFeedback(BuildContext context) async {
    final eventRepo = EventRepository();
    setLoading(true);
    final response = await eventRepo.createFeedbackQuestion(_questions);
    if(response?.status == 200){
      setLoading(false);
      Navigator.pushNamed(navKey.currentContext!, AppRoutes.eventCalender);
    }
    setLoading(false);

  }
}