# ops360

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Temp create flutter alises , All the commands can be accessed with "flutterWeb"
doskey flutterWeb="C:\flutter_3.27.2\bin\flutter.bat" $*


# build runner command for flutter web
dart run build_runner build

# To Run web for flutter
## Development
$ flutter run --target lib/main_development.dart

## UAT
$ flutter run --target lib/main_uat.dart

## Production
$ flutter run --flavor production --target lib/main_production.dart


# To create web build for flutter
## Development
$ flutter build web --release --target lib/main_development.dart --output build/dev-portal/portal

## Staging
$ flutter build web --release --target lib/main_uat.dart --output /build/uat-portal/portal

## Production
$ flutter build web --release --target lib/main_production.dart --output /build/production-portal/portal


# Development
$ flutter run --flavor development --target lib/main_development.dart
$ flutter build web --release --target lib/main_development.dart

# Staging
$ flutter run --flavor staging --target lib/main_staging.dart
$ flutter build web --release --target lib/main_staging.dart

# Production
$ flutter run --flavor production --target lib/main_production.dart
$ flutter build web --release --target lib/main_production.dart

