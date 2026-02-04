import 'dart:developer' as developer;

class AppLogger {
  static void log(String message, {String? name, Object? error}) {
    developer.log(
      message,
      name: name ?? 'IAP',
      error: error,
      time: DateTime.now(),
    );
  }

  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    developer.log(
      message,
      name: 'IAP_ERROR',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }
}
