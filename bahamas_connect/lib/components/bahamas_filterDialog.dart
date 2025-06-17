import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BahamasFilterDialog extends StatelessWidget {
  const BahamasFilterDialog({super.key});
  void _showFilterDialog(BuildContext context) {
    final List<String> categories = ['Work', 'Personal', 'Meeting', 'Reminder'];
    String? selectedCategory;

    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Options'),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Date Picker Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Select Date"),
                    TextButton(
                      onPressed: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          initialDate: selectedDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );
                        if (pickedDate != null) {
                          setState(() {
                            selectedDate = pickedDate;
                          });
                        }
                      },
                      child: Text("${selectedDate.toLocal()}".split(' ')[0]),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Category Chips
                const Text("Select Category"),
                Wrap(
                  spacing: 8,
                  children: categories.map<Widget>((category) {
                    return FilterChip(
                      label: Text(category),
                      selected: selectedCategory == category,
                      onSelected: (bool selected) {
                        setState(() {
                          selectedCategory = selected ? category : null;
                        });
                      },
                    );
                  }).toList(),
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: Navigator.of(context).pop,
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Handle the selected filters
              print("Selected Date: $selectedDate");
              print("Selected Category: $selectedCategory");

              // Close dialog
              Navigator.of(context).pop();
            },
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(

    );
  }
}
