@echo off
echo Starting Taxzilla Flutter App with Local Dev URL...
flutter run -d chrome --dart-define=BASE_URL=http://65.2.175.138:5000/v1 --web-browser-flag "--profile-directory=Profile 4"
pause
