import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:flutter/material.dart';

class EventReviewScreen extends StatefulWidget {
  const EventReviewScreen({super.key});

  @override
  State<EventReviewScreen> createState() => _EventReviewScreenState();
}

class _EventReviewScreenState extends State<EventReviewScreen> {
  int? overallRating;
  List<String> selectedAspects = [];

  final aspects = [
    'Speaker Presentations',
    'Networking Opportunities',
    'Venue & arrangements',
    'Other (Text Box)',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "title"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: Column(
              children: [
                _buildCard(
                  title: '1. How would you rate the event overall?',
                  children: [
                    _radioOption(0, 'Excellent'),
                    _radioOption(1, 'Good'),
                    _radioOption(2, 'Average'),
                    _radioOption(3, 'Poor'),
                  ],
                ),
                const SizedBox(height: 16),
                _buildCard(
                  title:
                      '2. What aspect of the event did you find most valuable?',
                  children: aspects.map(_checkboxOption).toList(),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCard({required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _radioOption(int value, String label) {
    return RadioListTile(
      value: value,
      groupValue: overallRating,
      onChanged: (val) {
        setState(() => overallRating = val as int);
      },
      title: Text(label),
      activeColor: Colors.deepOrange,
      controlAffinity: ListTileControlAffinity.leading,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.deepOrange),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _checkboxOption(String label) {
    return CheckboxListTile(
      value: selectedAspects.contains(label),
      onChanged: (val) {
        setState(() {
          if (val == true) {
            selectedAspects.add(label);
          } else {
            selectedAspects.remove(label);
          }
        });
      },
      title: Text(label),
      activeColor: Colors.deepOrange,
      controlAffinity: ListTileControlAffinity.leading,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.deepOrange),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
