# users_api

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


## Practice 14 — Environments

The application supports local, staging, production
and fake environments.

### Default

flutter run

### Fake Mode — No Network

flutter run --dart-define=USE_FAKES=true

### Local

flutter run --dart-define-from-file=env/local.json

### Staging

flutter run --dart-define-from-file=env/staging.json

### Production

flutter build apk --release --dart-define-from-file=env/prod.json

### Debug Host Override

In Debug Mode, open Settings -> Developer: API host.

Enter a hostname such as example.invalid to test
the application's offline handling.

The override is saved in SharedPreferences.
It is ignored in Release Mode.
