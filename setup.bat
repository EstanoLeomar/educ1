@echo off
flutter create --platforms=android,web --project-name readquest .
flutter pub get
echo Done. Add the Android manifest lines from README.md section 2, then run: flutter run -d chrome
