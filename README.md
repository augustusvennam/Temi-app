# LRIS FAQ Flutter App

A Flutter-based FAQ kiosk app for the **Laurier Robotics Innovation Student Society (LRIS)**.  
The app provides searchable club FAQs with a modern dark UI and optional voice output when running on a **Temi robot**.

## What this project offers

- Searchable FAQ experience for LRIS members and visitors
- Organized FAQ categories:
  - Robotics Basics
  - Competitions & Teams
  - Events & Logistics
- Tap-to-open detailed answer modal dialogs
- Responsive category card layout
- Dark-themed Material 3 interface matching the included design prototype
- Optional Temi robot text-to-speech (TTS) integration on supported hardware
- Automatic Temi environment detection with graceful fallback on non-Temi Android devices

## Tech stack

- **Flutter** (Dart, Material 3)
- **Android (Kotlin)** for native Temi bridge
- **Temi Android SDK** (`com.robotemi:sdk:1.137.1`)
- Flutter `MethodChannel` for Dart ↔ native communication

## Project structure

- `lib/main.dart` — complete Flutter app UI, FAQ data, search/filter logic, answer modal, Temi method calls
- `android/app/src/main/kotlin/com/example/lris_faq_flutter/MainActivity.kt` — Temi SDK integration (`isOnTemi`, `speak`, `cancelTts`, robot lifecycle)
- `android/app/src/main/AndroidManifest.xml` — Android app config and Temi skill metadata
- `design.html` — static visual design reference used for styling direction

## Temi integration details

The app communicates with Android native code through the `com.lris.faq/temi` channel.

Supported native methods:

- `isOnTemi` — detects whether Temi SDK is available
- `speak` — reads answer text aloud on Temi
- `cancelTts` — stops speech when dialog closes

Behavior:

- On Temi: selecting a question opens the answer dialog and speaks the answer
- Off Temi: all FAQ UI behavior remains functional, voice features are silently skipped

## Requirements

- Flutter SDK compatible with Dart `^3.11.1`
- Android toolchain (Gradle/Kotlin)
- Android min SDK 26
- Temi robot hardware is optional (required only for voice/robot-specific behavior)

## Getting started

1. Install Flutter and Android prerequisites.
2. From the project root, install dependencies:

   ```bash
   flutter pub get
   ```

3. Run on an Android device/emulator:

   ```bash
   flutter run
   ```

## Development commands

```bash
# Static analysis
flutter analyze

# Unit/widget tests
flutter test

# Build Android APK
flutter build apk
```

## Customizing FAQ content

FAQ categories and entries are currently defined directly in:

- `lib/main.dart` → `categories` map

You can add/edit categories, questions, and answers there to match updated LRIS information.

## Notes

- This repository is currently Android-focused due to Temi SDK usage.
- Temi-specific features are implemented to fail safely when the robot SDK is unavailable.
