
# Users App — Flutter REST Client

A Flutter application for viewing and managing user data
from a REST API, with offline support and automated tests.

## Screenshots

| Users List | Offline / Error |
|---|---|
| ![Users](docs/list.png) | ![Offline](docs/offline.png) |

## Features

- User list and user details
- Create user form
- REST API integration with JSONPlaceholder
- Login and secure token storage
- Dark mode and city filter
- Offline cache
- Profile photo selection
- Fake repository for offline testing
- Unit tests and widget tests
- Signed Android Release APK

## Run It

Install dependencies:

```bash
flutter pub get
```

Run with fake users (no network required):

```bash
flutter run --dart-define=USE_FAKES=true
```

Run with the production configuration:

```bash
flutter run --dart-define-from-file=env/prod.json
```

## Release

Version: 1.0.1+2

Android application ID: kz.merey.users

Release APK: app-arm64-v8a-release.apk

The signed APK is prepared for distribution.
See GitHub Releases once the release is published.

## Architecture

1. lib/features/ contains screens, models and repositories.
2. lib/core/api/ handles HTTP requests and API exceptions.
3. Repositories use interfaces and fake implementations.
4. Settings, tokens and cached users use separate storage.
5. Flutter unit and widget tests verify the application.

## Testing

Latest verified results:

- flutter analyze: No issues found
- flutter test: 14 tests passed
- tool/check_layers.sh: passed
- Release APK: built
- APK v2 signature: verified

## Technologies

- Flutter and Dart
- Provider / ChangeNotifier
- REST API and HTTP
- JSON serialization
- SharedPreferences
- Flutter Secure Storage
- Unit and widget testing
- Android APK signing

## Project Team

| Area | Owner | Reviewer |
|---|---|---|
| Flutter application | Project developer | To be confirmed |
| Testing | Project developer | To be confirmed |
| Android release | Project developer | To be confirmed |

## Development Decisions

- Feature-first architecture keeps related files together.
- Repository interfaces make testing independent of the API.
- Fake repositories provide predictable offline test data.
- Provider separates application state from UI widgets.
- Release keys are excluded from Git.

## GitHub

Repository: https://github.com/Mereyhaein/Flutter

The Flutter application is located in lab14/users_api.
