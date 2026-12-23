# taxzilla_app

Taxzilla Flutter project.

## How to Build.

For release mode.

Android

```bash
$ flutter build apk --obfuscate --split-debug-info=<output-directory>
```

Web

```bash
$ flutter build web --release --source-maps
```

Then

```bash
$ flutter pub run sentry_dart_plugin
```

## Generate Files

Change AppEnv default value before Generating.

```bash
dart run build_runner build
```


### Sentry Setup

https://docs.sentry.io/platforms/dart/guides/flutter/debug-symbols/dart-plugin/