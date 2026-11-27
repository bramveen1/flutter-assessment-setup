# Interview setup check

Thanks for coming to our technical interview! This tiny project checks that your laptop is ready.
It uses exactly the same Flutter version and packages as the exercise you'll get on the day, so
once this works, setup on the day takes a minute.

Use your own laptop, editor and OS (macOS, Linux and Windows all work), with your usual tools,
including any AI assistant you normally use.

## What you need

- `git`
- [Flutter](https://docs.flutter.dev/get-started/install) **3.44** (stable). We pin it with
  [FVM](https://fvm.app): with FVM installed, `fvm install` in this folder fetches the right
  version, and you put `fvm` in front of the `flutter` and `dart` commands below.
- Google Chrome (the app runs as a web app during the interview, so you don't need Xcode or
  Android Studio)
- Your editor or IDE of choice, with the Flutter plugin

## Run the check

```bash
flutter --version                         # Flutter 3.44.x
flutter pub get
flutter test
dart run tool/ping_server.dart            # terminal 1, leave it running
flutter run -d chrome --web-port 3333     # terminal 2
```

You're ready when `flutter test` ends with **All tests passed!** (3 tests) and the page in Chrome
shows "Status: ok".

The first `flutter run -d chrome` downloads Flutter's web tools; that's what we want out of the way
before the day.

If anything fails, just email us the error. We'd rather fix it before the interview than during it.

## On the day

Please arrive 15 minutes early. We'll get you on the wifi and you'll clone the exercise repository
then. You don't need to prepare anything else.
