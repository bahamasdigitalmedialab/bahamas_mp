import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../core/routes/routes.dart';
import '../../../core/services/repository/event_repository.dart';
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

  Future<void> getFeedback(String eventId) async {
    final eventRepo = EventRepository();

    setLoading(true);

    final response = await eventRepo.getFeedback(eventId);
    log("response code feedback ==> ${response?.status}");
    if(response?.status == 200){
      setLoading(false);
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