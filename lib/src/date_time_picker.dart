import 'package:flutter/material.dart';
import 'date_picker_view.dart';
import 'time_picker_view.dart';

class DateTimePicker extends StatefulWidget {
  final DateTime initialDateTime;
  final DateTime firstDate;
  final DateTime lastDate;

  const DateTimePicker({
    super.key,
    required this.initialDateTime,
    required this.firstDate,
    required this.lastDate,
  });

  @override
  State<DateTimePicker> createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDateTime;
    _selectedTime = TimeOfDay.fromDateTime(widget.initialDateTime);
  }

  void _handleDateChanged(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  void _handleTimeChanged(TimeOfDay time) {
    setState(() {
      _selectedTime = time;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_currentStep == 0 ? 'Select Date' : 'Select Time'),
      content: SizedBox(
        width: 300,
        height: 400,
        child: _currentStep == 0
            ? DatePickerView(
                initialDate: _selectedDate,
                firstDate: widget.firstDate,
                lastDate: widget.lastDate,
                onDateChanged: _handleDateChanged,
              )
            : TimePickerView(
                initialTime: _selectedTime,
                onTimeChanged: _handleTimeChanged,
              ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('CANCEL'),
        ),
        if (_currentStep == 0)
          ElevatedButton(
            onPressed: () {
              setState(() {
                _currentStep = 1;
              });
            },
            child: const Text('NEXT'),
          )
        else ...[
          TextButton(
            onPressed: () {
              setState(() {
                _currentStep = 0;
              });
            },
            child: const Text('BACK'),
          ),
          ElevatedButton(
            onPressed: () {
              final result = DateTime(
                _selectedDate.year,
                _selectedDate.month,
                _selectedDate.day,
                _selectedTime.hour,
                _selectedTime.minute,
              );
              Navigator.of(context).pop(result);
            },
            child: const Text('OK'),
          ),
        ],
      ],
    );
  }
}

Future<DateTime?> showDateTimePicker({
  required BuildContext context,
  required DateTime initialDateTime,
  required DateTime firstDate,
  required DateTime lastDate,
}) {
  return showDialog<DateTime>(
    context: context,
    builder: (context) => DateTimePicker(
      initialDateTime: initialDateTime,
      firstDate: firstDate,
      lastDate: lastDate,
    ),
  );
}
