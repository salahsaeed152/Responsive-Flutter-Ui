# Responsive Flutter UI

A responsive Flutter UI implementation for the Reckit task, built with clean architecture patterns, Riverpod state management, and adaptive layouts across mobile, tablet, and desktop breakpoints.

## Overview

This project demonstrates:
- Adaptive responsive layout with `responsive_framework` and `flutter_screenutil`
- Layered architecture (`data`, `domain`, `presentation`)
- Riverpod-based state management
- Mock data loading from local assets (`assets/trips_mock.json`)
- Localization setup and theming utilities
- Reusable UI components for platform-aware behavior

## Tech Stack

- Flutter (Dart 3)
- Riverpod / Hooks Riverpod
- GoRouter
- Dio + Retrofit
- Freezed + Json Serializable
- Responsive Framework
- Firebase Core

## Project Structure

```text
lib/
├── core/                  # app-wide config, routing, theme, network, helpers
├── features/
│   └── home/
│       ├── data/          # models, data sources, repositories impl
│       ├── domain/        # entities, repositories contracts, use-cases
│       └── presentation/  # screens, providers, widgets
├── widgets/               # shared reusable widgets
├── app.dart               # root app widget and responsive breakpoints
└── main.dart              # app bootstrap and initialization
```

## Getting Started

### Prerequisites

- Flutter SDK installed
- Dart SDK (bundled with Flutter)
- Android Studio / VS Code

### Setup

```bash
flutter pub get
```

### Run

```bash
flutter run
```

### Analyze

```bash
flutter analyze
```

## Firebase Setup (Required)

This repository does not store real Firebase secrets.

1. Create platform config files from examples:

```bash
cp android/app/google-services.json.example android/app/google-services.json
cp ios/Runner/GoogleService-Info.plist.example ios/Runner/GoogleService-Info.plist
```

2. Run the app with Firebase values via dart defines:

```bash
flutter run \
  --dart-define=FIREBASE_PROJECT_ID=YOUR_PROJECT_ID \
  --dart-define=FIREBASE_MESSAGING_SENDER_ID=YOUR_SENDER_ID \
  --dart-define=FIREBASE_STORAGE_BUCKET=YOUR_STORAGE_BUCKET \
  --dart-define=FIREBASE_ANDROID_API_KEY=YOUR_ANDROID_API_KEY \
  --dart-define=FIREBASE_ANDROID_APP_ID=YOUR_ANDROID_APP_ID \
  --dart-define=FIREBASE_IOS_API_KEY=YOUR_IOS_API_KEY \
  --dart-define=FIREBASE_IOS_APP_ID=YOUR_IOS_APP_ID \
  --dart-define=FIREBASE_IOS_BUNDLE_ID=YOUR_IOS_BUNDLE_ID \
  --dart-define=FIREBASE_WEB_API_KEY=YOUR_WEB_API_KEY \
  --dart-define=FIREBASE_WEB_APP_ID=YOUR_WEB_APP_ID \
  --dart-define=FIREBASE_WEB_AUTH_DOMAIN=YOUR_WEB_AUTH_DOMAIN \
  --dart-define=FIREBASE_WEB_MEASUREMENT_ID=YOUR_WEB_MEASUREMENT_ID \
  --dart-define=FIREBASE_WINDOWS_API_KEY=YOUR_WINDOWS_API_KEY \
  --dart-define=FIREBASE_WINDOWS_APP_ID=YOUR_WINDOWS_APP_ID \
  --dart-define=FIREBASE_WINDOWS_AUTH_DOMAIN=YOUR_WINDOWS_AUTH_DOMAIN \
  --dart-define=FIREBASE_WINDOWS_MEASUREMENT_ID=YOUR_WINDOWS_MEASUREMENT_ID
```

## Notes

- The initial route is `HomeScreen` (`/HomeRoute`).
- Home trips data is currently loaded from local mock JSON in `assets/trips_mock.json`.
- Responsive breakpoints are configured in `lib/app.dart`.

## Repository

GitHub repository: [salahsaeed152/Responsive-Flutter-Ui](https://github.com/salahsaeed152/Responsive-Flutter-Ui)
