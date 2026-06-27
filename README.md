# Student Grade Tracker

A simple Flutter app to add subjects with marks, see the grade for each one, and view a summary. Built with Provider for state management.

## Features

- Add a subject with a name and mark (0-100)
- See all subjects in a list, with name, mark, and grade
- Swipe a subject left to delete it
- See a summary: total subjects, average mark, and overall grade
- Switch between light and dark theme from the app bar

## Project Structure

```
lib/
├── main.dart
├── models/
│   └── subject.dart
├── providers/
│   ├── subject_provider.dart
│   ├── theme_provider.dart
│   └── navigation_provider.dart
├── theme/
│   └── app_themes.dart
├── screens/
│   ├── home_screen.dart
│   ├── add_subject_screen.dart
│   ├── subject_list_screen.dart
│   └── summary_screen.dart
└── widgets/
    └── grade_chip.dart
```

## How to Run

1. Clone the repo
   ```
   git clone <your-repo-url>
   cd student_grade_tracker
   ```

2. Get the platform folders (only needed once)
   ```
   flutter create .
   ```

3. Install packages
   ```
   flutter pub get
   ```

4. Run the app
   ```
   flutter run
   ```

## Grading Logic

- A: mark 80 or above
- B: mark 65 or above
- C: mark 50 or above
- F: below 50

The overall grade on the Summary screen uses the average mark with the same scale.

## State Management

All state is handled with Provider:
- `SubjectProvider` holds the list of subjects
- `ThemeProvider` holds the light/dark theme setting
- `NavigationProvider` holds which tab is selected

No `setState` is used anywhere in the app.