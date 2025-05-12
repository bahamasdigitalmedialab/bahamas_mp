import 'package:flutter/material.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  Map<int, Set<int>> selectedOptions = {};
  TextEditingController feedbackTextController = TextEditingController();
  Map<int, int?> selectedSingleOption = {};

  final List<Map<String, dynamic>> feedbackQuestions = [
    {
      'id': 1,
      'question': '1. How would you rate the event overall?',
      'type': 'checkbox', // Can select multiple
      'options': ['Excellent', 'Good', 'Average', 'Poor'],
    },
    {
      'id': 2,
      'question': '2. What aspect of the event did you find most valuable?',
      'type': 'checkbox', // Can select multiple
      'options': ['Speaker Presentations', 'Networking Opportunities', 'Venue & Arrangements', 'Other (Text Box)'],
    },
    {
      'id': 3,
      'question': '3. What improvements would you suggest for future events?',
      'type': 'text', // Text input
    },
    {
      'id': 4,
      'question': '3. How would you rate the event overall?', // Repeated question number in screenshot
      'type': 'single_checkbox', // Single selection using checkboxes
      'options': ['Yes', 'No'],
    },
  ];

  @override
  void initState() {
    super.initState();
    for (var question in feedbackQuestions) {
      if (question['type'] == 'checkbox') {
        selectedOptions[question['id']] = {};
      }
    }
  }

  @override
  void dispose() {
    feedbackTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Review',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.blueGrey[50],
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Event Name',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Event Name',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green[700],
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: const Text(
                            'General Event',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Date & time',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '05 March 2025',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Brief Description',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus',
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: feedbackQuestions.map((question) {
                  return FeedbackQuestionWidget(
                    question: question,
                    selectedOptions: selectedOptions,
                    selectedSingleOption: selectedSingleOption,
                    feedbackTextController: feedbackTextController,
                    onCheckboxChanged: (questionId, optionIndex, isSelected) {
                      setState(() {
                        if (question['type'] == 'checkbox') {
                          if (isSelected) {
                            selectedOptions[questionId]!.add(optionIndex);
                          } else {
                            selectedOptions[questionId]!.remove(optionIndex);
                          }
                        } else if (question['type'] == 'single_checkbox') {
                          if (isSelected) {
                            selectedSingleOption[questionId] = optionIndex;
                          } else {
                            selectedSingleOption[questionId] = null;
                          }
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  debugPrint('Submitted Feedbacks:');
                  selectedOptions.forEach((questionId, options) {
                    debugPrint('Question $questionId (Checkbox): Selected options indices: $options');
                  });
                  selectedSingleOption.forEach((questionId, optionIndex) {
                    debugPrint('Question $questionId (Single Checkbox): Selected option index: $optionIndex');
                  });
                  debugPrint('Text Feedback: ${feedbackTextController.text}');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00778B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'Submit Feedback',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class FeedbackQuestionWidget extends StatelessWidget {
  final Map<String, dynamic> question;
  final Map<int, Set<int>> selectedOptions;
  final Map<int, int?> selectedSingleOption;
  final TextEditingController feedbackTextController;
  final Function(int questionId, int optionIndex, bool isSelected) onCheckboxChanged;

  const FeedbackQuestionWidget({
    required this.question,
    required this.selectedOptions,
    required this.selectedSingleOption,
    required this.feedbackTextController,
    required this.onCheckboxChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question['question']!,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (question['type'] == 'checkbox')
            Column(
              children: (question['options'] as List<String>).asMap().entries.map((entry) {
                int index = entry.key;
                String optionText = entry.value;
                bool isSelected = selectedOptions[question['id']]?.contains(index) ?? false;

                return CheckboxListTile(
                  title: Text(optionText),
                  value: isSelected,
                  onChanged: (bool? newValue) {
                    onCheckboxChanged(question['id'], index, newValue ?? false);
                  },
                  side: BorderSide(color: Colors.orange),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                );
              }).toList(),
            ),
          if (question['type'] == 'single_checkbox')
            Column(
              children: (question['options'] as List<String>).asMap().entries.map((entry) {
                int index = entry.key;
                String optionText = entry.value;
                bool isSelected = selectedSingleOption[question['id']] == index;
                return CheckboxListTile(
                  title: Text(optionText),
                  value: isSelected,
                  fillColor: WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
                    if (states.contains(WidgetState.selected)) {
                      return Colors.orange;
                    }
                    return Colors.orange;
                  }),
                  onChanged: (bool? newValue) {
                    onCheckboxChanged(question['id'], index, newValue ?? false);
                  },
                  side: const BorderSide(color: Colors.orange, width: 1.5),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                );
              }).toList(),
            ),
          if (question['type'] == 'text')
            TextField(
              controller: feedbackTextController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Type your response...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
        ],
      ),
    );
  }
}
