# HOHO SKIN
1. `flutter create hoho_skin` (Flutter 3.29 or newer).
2. Copy `lib/`, `pubspec.yaml` and `analysis_options.yaml` from this zip over the new project.
3. Delete `test/widget_test.dart` (it tests the default counter app).
4. For Android release builds, add inside `<manifest>` in `android/app/src/main/AndroidManifest.xml`:
   `<uses-permission android:name="android.permission.INTERNET"/>`
5. `flutter pub get` then `flutter run`.

Photos are Unsplash links in `lib/data/mock_products.dart`. Check each one, and swap in your own licensed product photography before publishing.
