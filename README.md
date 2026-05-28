# Flutter Date Time Picker Library

A highly customizable and easy-to-use Date and Time picker for Flutter applications. This library provides a unified, two-step dialog flow to select both a date and a time in a single interaction.

## Features

- **Unified Flow**: Combines date and time selection into one cohesive multi-step dialog.
- **Material Design**: Built using standard Material Design components for a familiar user experience.
- **Range Support**: Easily set `firstDate` and `lastDate` constraints.
- **Lightweight**: Minimum dependencies, focusing on core functionality.
- **Fully Integrated**: Works seamlessly with Flutter's built-in `showDialog` patterns.

## Getting Started

### Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  flutter_date_time_picker_library:
    path: path/to/library # Use 'path' for local development or the git URL
```

### Usage

Import the library:

```dart
import 'package:flutter_date_time_picker_library/flutter_date_time_picker_library.dart';
```

Call the `showDateTimePicker` function:

```dart
final DateTime? picked = await showDateTimePicker(
  context: context,
  initialDateTime: DateTime.now(),
  firstDate: DateTime(2000),
  lastDate: DateTime(2100),
);

if (picked != null) {
  print("Selected Date & Time: $picked");
}
```

## Running the Demo

A sample application is provided in the `datetimetest` directory. To run it:

1. Navigate to the demo directory:
   ```bash
   cd datetimetest
   ```
2. Run the app:
   ```bash
   flutter run
   ```

## Running Tests

To ensure the library is working correctly, you can run the included unit tests:

```bash
flutter test
```

## License

This project is licensed under the MIT License - see the LICENSE file for details.
