# CareerMind

A career test built with Flutter. It is based on the RIASEC (Holland) model: you rate statements from 1 to 5, and the app scores six interest dimensions and suggests career paths. A second set of questions narrows the result down.

- English, Turkish and Spanish
- Results are saved on the device, with a test history
- The web version is set up for Firebase Hosting

## Run

```bash
flutter pub get
flutter run -d chrome
```

Build the web version with `flutter build web`, and run the tests with `flutter test`.

## Layout

- `lib/data/` – questions per language
- `lib/services/scoring_service.dart` – scoring
- `lib/screens/` – screens
- `lib/l10n/` – interface translations
