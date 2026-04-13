# theme_app

A Flutter sample that demonstrates a complete adaptive theming system.

## Features

- Light and dark `ThemeData` packages designed with `ColorScheme.fromSeed` and Material 3 defaults.
- Custom `CustomColors` `ThemeExtension` that surfaces branded palette colors to widgets.
- `ThemeProvider` (`ChangeNotifier`) that loads/saves the selected mode to `SharedPreferences`, exposes `ThemeMode.light`, `.dark`, and `.system`, and animates theme transitions.
- Widgets throughout the home screen consume `Theme.of(context)` for colors, typography, buttons, FAB, cards, and list tiles.
- Toggle buttons + app bar actions let users switch modes with smooth animations and persistence.

## Getting started

1. Install Flutter SDK (recommended version as per the SDK constraint in `pubspec.yaml`).
2. Run `flutter pub get` (or `dart pub get --no-example`) to resolve dependencies including `provider` and `shared_preferences`.
3. Launch the app on a simulator or device with `flutter run`.

## Development notes

- Tests use `SharedPreferences.setMockInitialValues` because the app relies on persistent storage during provider initialization.
- Theme customization happens in `lib/theme/theme_provider.dart` (light/dark ThemeData, `CustomColors`) and the UI uses `Theme.of(context).copyWith` when needed for local overrides.
- `Main` wires the provider via `ChangeNotifierProvider` before `runApp`, so the saved mode is applied before widgets build.

## Resources

- [Flutter theming guide](https://docs.flutter.dev/development/ui/widgets/theme)
- [Material 3 theming](https://m3.material.io/)
