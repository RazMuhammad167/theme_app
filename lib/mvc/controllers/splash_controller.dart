import 'dart:async';

/// Simple controller that controls how long the splash screen shows.
class SplashController {
  final Duration delay;

  SplashController({Duration? delay}) : delay = delay ?? const Duration(milliseconds: 2300);

  /// Returns a future that completes when the app is ready to move on.
  Future<void> initialize() => Future.delayed(delay);
}
