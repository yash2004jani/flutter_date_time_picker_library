# Flutter Date Time Picker Library

A highly customizable and easy-to-use Date and Time picker for Flutter applications. This library provides a unified, two-step dialog flow to select both a date and a time in a single interaction.

## When To Use
Use **Flutter Date Time Picker** when you need:

*   Unified Date and Time selection in a single flow
*   Booking systems (Appointments, Flights, Hotels)
*   Event scheduling
*   Reminder settings
*   Task management apps
*   Clean and consistent Material Design UI

This package helps reduce the friction of opening separate date and time dialogs, providing a smoother experience for your users.
## Demo
![Demo Video](assets/date%20time%20picker.mp4)

## Perfect For
✅ Booking Apps ✅ Scheduling Systems ✅ Enterprise Apps ✅ Task Managers ✅ Fast Flutter Development ✅ Reusable UI Systems

## Features
| Feature | Supported |
| :--- | :--- |
| Unified Date & Time Flow | ✅ |
| Material Design UI | ✅ |
| Range Support (`firstDate`, `lastDate`) | ✅ |
| Initial Value Selection | ✅ |
| Custom Context Integration | ✅ |
| Step-by-step Navigation | ✅ |
| Automatic Date Formatting | ✅ |

## Parameters

### `showDateTimePicker` Function
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `context` | `BuildContext` | **Required** | The context in which to show the dialog |
| `initialDateTime` | `DateTime` | **Required** | The initial date and time to display |
| `firstDate` | `DateTime` | **Required** | The earliest date the user is allowed to pick |
| `lastDate` | `DateTime` | **Required** | The latest date the user is allowed to pick |

## Installation
Add dependency in `pubspec.yaml`

```yaml
dependencies:
  flutter_date_time_picker_library:
    path: path/to/library # Use local path or git URL
```

## Import
```dart
import 'package:flutter_date_time_picker_library/flutter_date_time_picker_library.dart';
```

## Usage Example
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
A sample application is provided in the `datetimetest` directory.

1.  Navigate to the demo directory:
    ```bash
    cd datetimetest
    ```
2.  Run the app:
    ```bash
    flutter run
    ```

## Running Tests
To ensure the library is working correctly, you can run the included unit tests:

```bash
flutter test
```

## License
MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
