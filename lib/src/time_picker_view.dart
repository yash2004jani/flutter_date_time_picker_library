import 'package:flutter/material.dart';

class TimePickerView extends StatelessWidget {
  final TimeOfDay initialTime;
  final ValueChanged<TimeOfDay> onTimeChanged;

  const TimePickerView({
    super.key,
    required this.initialTime,
    required this.onTimeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TimePickerConfig(
      initialTime: initialTime,
      onTimeChanged: onTimeChanged,
    );
  }
}

class TimePickerConfig extends StatefulWidget {
  final TimeOfDay initialTime;
  final ValueChanged<TimeOfDay> onTimeChanged;

  const TimePickerConfig({
    super.key,
    required this.initialTime,
    required this.onTimeChanged,
  });

  @override
  State<TimePickerConfig> createState() => _TimePickerConfigState();
}

class _TimePickerConfigState extends State<TimePickerConfig> {
  late TimeOfDay _selectedTime;

  @override
  void initState() {
    super.initState();
    _selectedTime = widget.initialTime;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('Tap to set time'),
            trailing: Text(
              _selectedTime.format(context),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            onTap: () async {
              final TimeOfDay? picked = await showTimePicker(
                context: context,
                initialTime: _selectedTime,
              );
              if (picked != null && picked != _selectedTime) {
                setState(() {
                  _selectedTime = picked;
                });
                widget.onTimeChanged(picked);
              }
            },
          ),
        ],
      ),
    );
  }
}
