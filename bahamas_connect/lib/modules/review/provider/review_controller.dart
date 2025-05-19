import 'package:flutter/material.dart';

class FeedbackState extends ChangeNotifier {
  final List<Map<String, dynamic>> feedbackQuestions = [
    {
      'id': 1,
      'question': '1. How would you rate the event overall?',
      'type': 'checkbox',
      'options': ['Excellent', 'Good', 'Average', 'Poor'],
    },
    {
      'id': 2,
      'question': '2. What aspect of the event did you find most valuable?',
      'type': 'checkbox',
      'options': ['Speaker Presentations', 'Networking Opportunities', 'Venue & Arrangements', 'Other (Text Box)'],
    },
    {
      'id': 3,
      'question': '3. What improvements would you suggest for future events?',
      'type': 'text',
    },
    {
      'id': 4,
      'question': '3. How would you rate the event overall?',
      'type': 'single_checkbox',
      'options': ['Yes', 'No'],
    },
  ];

  final Map<int, Set<int>> _selectedOptions = {};
  final Map<int, int?> _selectedSingleOption = {};
  final TextEditingController _feedbackTextController = TextEditingController();

  Map<int, Set<int>> get selectedOptions => _selectedOptions;
  Map<int, int?> get selectedSingleOption => _selectedSingleOption;
  TextEditingController get feedbackTextController => _feedbackTextController;

  FeedbackState() {
    for (var question in feedbackQuestions) {
      if (question['type'] == 'checkbox') {
        _selectedOptions[question['id']] = {};
      }
    }
  }

  void toggleCheckbox(int questionId, int optionIndex, bool isSelected) {
    if (isSelected) {
      _selectedOptions[questionId]!.add(optionIndex);
    } else {
      _selectedOptions[questionId]!.remove(optionIndex);
    }
    notifyListeners();
  }

  void setSingleCheckbox(int questionId, int? optionIndex, bool isSelected) {
    if (isSelected) {
      _selectedSingleOption[questionId] = optionIndex;
    } else {
      _selectedSingleOption[questionId] = null;
    }
    notifyListeners();
  }
  String get feedbackText => _feedbackTextController.text;

  @override
  void dispose() {
    _feedbackTextController.dispose();
    super.dispose();
  }
}