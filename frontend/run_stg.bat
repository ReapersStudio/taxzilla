@echo off
echo Starting Taxzilla Flutter App with Staging URL...
flutter run -d chrome --dart-define=BASE_URL=https://stag.api.taxzilla.in/v1
pause
