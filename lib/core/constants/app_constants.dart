/// Pure Dart constants used across the application.
abstract final class AppConstants {
  static const String appName = 'Abhyas';
  static const String appTagline = 'Practice, every day.';
  static const String developerName = 'Shekhar';
  static const String feedbackEmail = 'shekharroy5292@gmail.com';
  static const String privacyStatement =
      'Your data stays on this device. If you turn on Cloud Sync it goes only to your own Firebase project.';
  static const String databaseFileName = 'habit_tracker.sqlite';

  static const double minDesktopWidth = 420;
  static const double minDesktopHeight = 640;

  static const double compactBreakpoint = 600;
  static const double expandedBreakpoint = 1024;

  static const int defaultDayRolloverHour = 4;
  static const int defaultFreezeEarnEveryN = 7;
  static const int defaultFreezeMaxBalance = 2;
  static const int defaultSnoozeMinutes = 10;
  static const double defaultPerfectDayThreshold = 0.80;
}
