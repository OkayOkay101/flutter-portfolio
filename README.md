# Flutter Portfolio

Coursework Flutter projects rebuilt as one Android app with 23 pages that works without a server, an API key or a network connection.

[อ่านภาษาไทย](README_TH.md) · [All 23 pages and their origins](docs/features.md)

![The 23 pages in English](docs/screenshots/pages-en.png)

## What is inside

| Category | Pages | Highlights |
|---|---|---|
| Tools | 4 | BMR/TDEE calculator, spam detector, six sorting algorithms, circular queue |
| Games | 5 | Sliding puzzle, number guessing, tap game, two Flame games |
| On-device database | 3 | Tasks, contacts and groups, inventory (SQLite) |
| Mock API | 3 | REST-style tasks, albums, sample "AI" replies |
| Maps | 1 | A drawn sample map with add, edit and delete |
| Media | 1 | Player for a melody generated for this app |
| Flutter Basics | 6 | State, layout, navigation, forms, clock, WebView |

- English and Thai, switchable in the app. Some sample records stay in English.
- Server-backed features use in-memory mock data. The release APK does not request the `INTERNET` permission.

## Requirements

- Flutter 3.50.1 (Dart 3.14), the version used to build this repo
- JDK 21 and an Android SDK with platform 36
- A device or emulator with Android 7.0 (API 24) or later

## Build and run

```bash
flutter pub get
flutter run
flutter build apk --release
```

The release build is signed with the debug key. Use your own signing key before distributing it.

## Test

```bash
flutter analyze
flutter test
```

## Project layout

- `lib/app/`: shell, theme, language setting and the page registry
- `lib/features/<category>/`: one folder per category; logic is kept apart from widgets
- `lib/l10n/`: English and Thai strings
- `test/`: unit and widget tests
- `tool/generate_melody.dart`: creates `assets/audio/melody.wav`

[How pages are built, tested and known limits](docs/development.md). This repository has no license file.
