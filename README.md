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

## Notes

- The initial route is `HomeScreen` (`/HomeRoute`).
- Home trips data is currently loaded from local mock JSON in `assets/trips_mock.json`.
- Responsive breakpoints are configured in `lib/app.dart`.

## Repository

GitHub repository: [salahsaeed152/Responsive-Flutter-Ui](https://github.com/salahsaeed152/Responsive-Flutter-Ui)
