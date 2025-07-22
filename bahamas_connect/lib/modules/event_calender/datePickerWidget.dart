import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateAndTimeRangePicker extends StatefulWidget {
  final Function(DateTime date, String startTime, String endTime) onSelected;

  const DateAndTimeRangePicker({super.key, required this.onSelected});

  @override
  State<DateAndTimeRangePicker> createState() => _DateAndTimeRangePickerState();
}

class _DateAndTimeRangePickerState extends State<DateAndTimeRangePicker> {
  DateTime? selectedDate;
  TimeOfDay? startTime;
  TimeOfDay? endTime;

  final timeFormat = DateFormat('hh:mm a');

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        startTime = null; // Reset times if date changes
        endTime = null;
      });
    }
  }
  Future<void> _pickTime(bool isStart) async {
    final initialTime = TimeOfDay.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: isStart ? initialTime : (endTime ?? initialTime),
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          startTime = picked;
          // If end time is set and before new start time, reset end time
          if (endTime != null && picked.compareTo(endTime!) > 0) {
            endTime = null;
          }
        } else {
          // Prevent setting end time before start time
          if (startTime == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Please select start time first')),
            );
            return;
          }
          if (picked.compareTo(startTime!) < 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('End time cannot be before start time')),
            );
            return;
          }
          endTime = picked;
        }
      });
    }
  }

  String formatTime(TimeOfDay? time) {
    if (time == null) return '--:--';
    final dt = DateTime(0, 1, 1, time.hour, time.minute);
    return timeFormat.format(dt);
  }

  void _submit() {
    if (selectedDate == null || startTime == null || endTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select date and both times')),
      );
      return;
    }

    // Validate end time is not before start time
    if (startTime!.compareTo(endTime!) > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('End time cannot be before start time')),
      );
      return;
    }

    widget.onSelected(
      selectedDate!,
      formatTime(startTime),
      formatTime(endTime),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: _pickDate,
          child: Text(selectedDate == null
              ? 'Pick Date'
              : DateFormat('yyyy-MM-dd').format(selectedDate!)),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () => _pickTime(true),
          child: Text('Start Time: ${formatTime(startTime)}'),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () => _pickTime(false),
          child: Text('End Time: ${formatTime(endTime)}'),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Confirm'),
        ),
      ],
    );
  }
}