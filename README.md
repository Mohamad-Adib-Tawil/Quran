# Quran App

A Flutter app for reading the Quran and playing surah recitations. The project
includes an Arabic reading interface, a surah index, bookmarks, search, and
saved reading preferences.

## Run locally

Use Flutter with a bundled Dart SDK that satisfies `^3.10.3`, as declared in
[`pubspec.yaml`](pubspec.yaml). Start an Android emulator or iOS simulator, or
connect a device, then run these commands from the repository root.

```sh
flutter --version
flutter pub get
flutter devices
flutter run
```

If more than one device is available, pass its ID from `flutter devices` to
`flutter run -d <device-id>`. Surah playback uses network URLs from
[`assets/audio/audio_urls.json`](assets/audio/audio_urls.json).

## Development

- [Arabic project guide](PROJECT_GUIDE_AR.md) covers the project structure,
  dependency injection, reading interface, and audio flow.
- Run `flutter analyze` and `flutter test` from the repository root.

## التوثيق

اقرأ [دليل المشروع بالعربية](PROJECT_GUIDE_AR.md) للتعرّف على بنية التطبيق
وطريقة عرض القرآن وتشغيل التلاوات.
