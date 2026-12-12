
# Exam Schedule

A Flutter mobile application for displaying and managing an exam schedule.

## About the Application

The application displays a list of university exams with their dates, times, and assigned rooms. Users can open each exam to view additional details and check how much time remains until the exam.

## Features

- Display of 10 exams.
- Chronological sorting by exam date and time.
- Different colors for past and upcoming exams.
- Exam details screen.
- Remaining time calculation in days and hours.
- Display of exam dates, times, and rooms.
- Total number of exams.
- Reusable ExamCard widget.

## Technologies

- Flutter
- Dart
- Android Studio Emulator
- IntelliJ IDEA

## Project Structure

```text
lib/
├── main.dart
├── models/
│   └── exam.dart
├── screens/
│   ├── exam_list_screen.dart
│   └── exam_details_screen.dart
└── widgets/
    └── exam_card.dart

test/
└── widget_test.dart
```

## Running the Application

1. Clone the repository:

```bash
git clone https://github.com/stefanmitkovski4/exam-schedule.git
```

2. Open the project directory:

```bash
cd exam-schedule
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Running Tests

Execute the following command:

```bash
flutter test
```

## Author

Stefan Mitkovski

Student Index: 236088
