import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_date_time_picker_library/flutter_date_time_picker_library.dart';

void main() {
  testWidgets('DateTimePicker displays initial date', (WidgetTester tester) async {
    final initialDateTime = DateTime(2023, 10, 1, 10, 30);
    final firstDate = DateTime(2023, 1, 1);
    final lastDate = DateTime(2023, 12, 31);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () {
                  showDateTimePicker(
                    context: context,
                    initialDateTime: initialDateTime,
                    firstDate: firstDate,
                    lastDate: lastDate,
                  );
                },
                child: const Text('Show Picker'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Picker'));
    await tester.pumpAndSettle();

    expect(find.text('Select Date'), findsOneWidget);
    // CalendarDatePicker should show the current month/year
    expect(find.text('October 2023'), findsOneWidget);
  });

  testWidgets('DateTimePicker transitions to time selection', (WidgetTester tester) async {
    final initialDateTime = DateTime(2023, 10, 1, 10, 30);
    final firstDate = DateTime(2023, 1, 1);
    final lastDate = DateTime(2023, 12, 31);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () {
                  showDateTimePicker(
                    context: context,
                    initialDateTime: initialDateTime,
                    firstDate: firstDate,
                    lastDate: lastDate,
                  );
                },
                child: const Text('Show Picker'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Picker'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();

    expect(find.text('Select Time'), findsOneWidget);
    expect(find.text('10:30 AM'), findsOneWidget);
  });
}
