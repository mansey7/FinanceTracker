# Personal Finance Tracker

Flutter app for tracking income/expense transactions. Persists data locally with Hive, uses Bloc for state management, supports light/dark theme.

## Running it

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

For iOS you'll need CocoaPods (`cd ios && pod install && cd ..` first).

## Stack

- **Bloc** / Cubit for state management
- **Hive** for local storage
- **Freezed** for immutable state + models
- **SharedPreferences** for theme preference

## Architecture decisions

Follows clean architecture — domain layer has entities and use cases with no framework deps, data layer handles Hive persistence and model mapping, presentation layer has the Bloc and UI.

```
lib/
├── domain/          # entities, repository interface, use cases
├── data/            # Hive datasource, models, repository impl
└── presentation/    # bloc, screens, widgets
```

## What I would improve with more time
Add more tests, especially for the Bloc and UI layers.
Add more filters to the transaction list (category, amount range).
Add support for multiple accounts.

## Time spent 
About 6 hours total, 3 hours on Wednesday, 3 hours on Thursday.