# Titan Life OS (v2 rebuild) - Android + Web

One Flutter codebase for Android and Web (installable PWA). Offline-first,
no third-party runtime dependencies yet.

## Features so far
1. Foundation: responsive shell (bottom bar on phones, side rail on wide
   screens), dark Material 3 theme, loading / error / empty views.
2. Exercise Library: 234 exercises by muscle, with warm-ups, stretches,
   yoga asanas and cardio; 4 levels (Beginner, Intermediate, Pro, Pro Titan);
   styles (calisthenics, weight training, aerobics, HIIT, plyometrics, yoga,
   mobility); splits (full / upper / lower / push / pull / legs / core);
   home / gym / outdoor and indoor / outdoor filters; search; detail sheet.

## Layout
    lib/core/                 Result, LoadState, Notifier, shared widgets
    lib/app/                  theme, adaptive shell, TitanApp
    lib/features/home/
    lib/features/exercise_library/
        domain/               models + filter logic (pure Dart)
        data/                 exercise data + repository interface
        application/          controller (pure Dart)
        presentation/         screens and widgets
    test/                     unit tests + widget tests
    tool/configure_platforms.py   names the app / PWA after `flutter create`
    .github/workflows/ci.yml  analyze, test, build web + APK

Frontend code lives in `lib/features/<feature>/presentation/` and `lib/app/`.

## Running it (GitHub Actions does the building)
1. Create a private GitHub repo and upload ALL files, including the hidden
   `.github` folder. If your file picker skips it, use "Add file -> Create new
   file" and type `.github/workflows/ci.yml`, then paste the contents.
2. Open the Actions tab. The CI job generates the android/ and web/ folders,
   analyzes, tests, and builds the web app and a release APK.
3. Download `titan-android-apk` or `titan-web` from the run's Artifacts.

Locally (with Flutter installed):

    flutter create --platforms=android,web --org com.titanlifeos --project-name titan_life_os .
    python3 tool/configure_platforms.py
    flutter pub get && flutter analyze && flutter test && flutter run -d chrome

## What was verified, and how
Verified by compiling and running with a real Dart SDK (3.14):
- analyzer: no issues on all pure-Dart code and unit tests
- 54 unit tests pass (data integrity, filters, controller states, models)
- tool/configure_platforms.py tested on sample flutter-create output (twice,
  to prove it is idempotent) and with missing files
- CI workflow YAML parses; every Dart file passes a syntax parse

NOT verified (no Flutter SDK was available): `flutter analyze` on the UI
files, the widget tests (test/widget_test.dart, exercise_library_screen_test.dart),
`flutter test`, any web or APK build. Treat the first GitHub Actions run as
the real check and send me its log if anything fails.

## Known limitations
- Lints (flutter_lints) not run; CI uses `--no-fatal-infos`, so only errors
  and warnings fail the build.
- Default Flutter launcher/PWA icons; replace web/icons/* and the Android
  mipmaps before release.
- Release APK is debug-signed. A Play Store release needs your own keystore.
- Nothing is saved yet (no storage dependency until a feature needs it).
