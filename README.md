# PAPPU TV — starter source

This is a starter Flutter UI project, not an installable APK.

## What is included
- Dark PAPPU TV home screen
- Home / Movies / Series / Search / Settings navigation
- TV-friendly focus highlight for remote navigation
- Server URL settings screen (demo placeholder only)

## Important limitations
- No real video catalogue or server API is connected yet.
- No video playback engine is included yet, so 4K playback is not enabled.
- This source has not been built or tested on a Google TV device.
- A developer must create the Android project wrapper, configure Android TV launch support,
  add a compatible media player, connect your server API, and build/sign the APK.

## Build outline
1. Install Flutter SDK and Android Studio on a computer.
2. Run `flutter create --platforms=android .` in this folder.
3. Replace the generated `lib/main.dart` and `pubspec.yaml` with these files if needed.
4. Run `flutter pub get`.
5. Configure the Android manifest for Android TV and test with a TV/emulator.
6. Add the media player and server API before producing a release APK.
