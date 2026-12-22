import 'package:intl/intl.dart';

import 'date_keys.dart';

/// Parses and formats exam target dates supporting both exact dates
/// (`yyyy-MM-dd`) and month-only estimates (`yyyy-MM`).
class ExamDateHelper {
  ExamDateHelper._();

  static final RegExp _monthOnlyPattern = RegExp(r'^(\d{4})-(\d{2})$');

  static bool isMonthEstimate(String raw) =>
      _monthOnlyPattern.hasMatch(raw.trim());

  /// Resolves [raw] (`yyyy-MM-dd` or `yyyy-MM`) to a local [DateTime] at midnight.
  /// Month-only estimates resolve to the 1st day of that month.
  static DateTime parse(String raw) {
    final trimmed = raw.trim();
    final match = _monthOnlyPattern.firstMatch(trimmed);
    if (match != null) {
      final year = int.parse(match.group(1)!);
      final month = int.parse(match.group(2)!).clamp(1, 12);
      return DateTime(year, month, 1);
    }
    try {
      return DateKeys.parse(trimmed);
    } catch (_) {
      final now = DateTime.now();
      return DateTime(now.year, now.month, now.day);
    }
  }

  /// Returns whole days from [todayKey] (`yyyy-MM-dd`) until [examDateRaw].
  static int daysLeft(String examDateRaw, String todayKey) {
    final target = parse(examDateRaw);
    final today = DateKeys.parse(todayKey);
    return target.difference(today).inDays;
  }

  /// Formats [raw] for UI display (`Est. May 2027` or `15 May 2027`).
  static String formatDisplay(String raw) {
    final dt = parse(raw);
    if (isMonthEstimate(raw)) {
      return 'Est. ${DateFormat('MMM yyyy').format(dt)}';
    }
    return DateFormat('d MMM yyyy').format(dt);
  }

  /// Formats a human-readable countdown reminder string.
  static String countdownText(String examName, String examDateRaw, String todayKey) {
    final days = daysLeft(examDateRaw, todayKey);
    final dateLabel = formatDisplay(examDateRaw);
    if (days > 1) {
      return '$examName: $days days left ($dateLabel)';
    }
    if (days == 1) {
      return '$examName: 1 day left ($dateLabel)';
    }
    if (days == 0) {
      return '$examName: Exam day today! ($dateLabel)';
    }
    return '$examName: ${-days}d past ($dateLabel)';
  }
}
