# Expense Tracker

A standalone iOS prototype for recording purchases and checking monthly spending. It uses the hosted `soft_ui_flutter` package and starts with fictional USD transactions for the current and previous months. Each month has an $800 demo budget. Closing the app resets the session.

With Flutter 3.50.1 or newer and a booted iOS simulator, run:

```sh
flutter pub get
flutter run -d <simulator-id>
```

Run `flutter analyze` and `flutter test` to check the app. The widget tests exercise saving, correction, search, filtering, details, monthly totals, category spending and cancellation.
