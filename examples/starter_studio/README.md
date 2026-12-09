# Starter Studio

A single-screen Flutter prototype for planning a starter feed at 9 PM around a morning mixing time. It uses the workspace Soft Surface theme, a segmented time selector, a local ingredient photograph and a locally saved plan. The photo is cropped from the previously generated sourdough design study.

Run from this directory with Flutter 3.50.1 and an iOS simulator:

```sh
flutter pub get
flutter run
```

Select 6, 7 or 8 AM to change the overnight window and ingredient weights. Save the plan, close the app and reopen it to restore the saved time. The three schedules are demonstration data for a sample starter at 22°C. They are not a fermentation model.

Run the interaction check on a simulator with `flutter test integration_test/plan_test.dart -d <device-id>`. The check resets this demo's saved plan and writes a sample selection to verify saving. The package and widget gallery are separate from this app.
