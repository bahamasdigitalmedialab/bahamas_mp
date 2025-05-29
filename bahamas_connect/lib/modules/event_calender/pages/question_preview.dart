import 'package:flutter/material.dart';
import '../models/feedbackCreate_model.dart';

class FeedbackPreviewScreen extends StatelessWidget {
  final List<FeedbackQuestionModel> questions;

  const FeedbackPreviewScreen({super.key, required this.questions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Preview Feedback")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: questions.length,
          itemBuilder: (context, index) {
            final q = questions[index];

            return Card(
              elevation: 3,
              margin: EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Q${index + 1}: ${q.question}", style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text("Type: ${q.type == "single_choice"
                        ? "Single Choice"
                        : q.type == "multi_choice"
                        ? "Multi-Choice"
                        : "Text Input"}"),
                    if (q.type != "text")
                      Wrap(
                        spacing: 8,
                        children: q.options.map((opt) => Chip(label: Text(opt))).toList(),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Save all questions
          print("All Questions: ${questions.map((q) => q.toJson()).toList()}");
          Navigator.pop(context);
        },
        label: Text("Save All"),
        icon: Icon(Icons.save),
      ),
    );
  }
}