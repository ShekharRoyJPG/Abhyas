import 'dart:developer' as dev;

/// Lightweight logger that never logs secrets (tokens, keys, passwords).
abstract final class AppLogger {
  static void info(String message, {String tag = 'HabitTracker'}) {
    dev.log(message, name: tag, level: 800);
  }

  static void warn(String message, {String tag = 'HabitTracker', Object? error}) {
    dev.log(message, name: tag, level: 900, error: error);
  }

  static void error(
    String message, {
    String tag = 'HabitTracker',
    Object? error,
    StackTrace? stackTrace,
  }) {
    dev.log(
      message,
      name: tag,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
