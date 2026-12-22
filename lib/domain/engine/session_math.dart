import '../../core/utils/date_keys.dart';

/// Pure-Dart logical-day, midnight-safe session math, and Epley 1RM
/// calculations (Sections 17.3 & 17.7).
abstract final class SessionMath {
  /// Parses an `HH:mm` string (24-hour).
  ///
  /// Rejects inputs without a colon (`:`) with a friendly [FormatException]
  /// per Section 17.7.
  static ({int hour, int minute}) parseTimeOfDay(String raw) {
    final trimmed = raw.trim();
    if (!trimmed.contains(':')) {
      throw const FormatException(
        'Please enter time as HH:MM with a colon (e.g. 21:30).',
      );
    }
    final parts = trimmed.split(':');
    if (parts.length != 2) {
      throw const FormatException(
        'Invalid time format. Use HH:MM (e.g. 21:30).',
      );
    }
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null ||
        minute == null ||
        hour < 0 ||
        hour > 23 ||
        minute < 0 ||
        minute > 59) {
      throw const FormatException(
        'Hour must be 00–23 and minute must be 00–59.',
      );
    }
    return (hour: hour, minute: minute);
  }

  /// Resolves a start/end `HH:mm` pair on a logical `anchorDateKey` (`yyyy-MM-dd`)
  /// into concrete local [DateTime]s, rolling `endAt` to the next day if
  /// `endTime <= startTime` (midnight-safe, e.g. `21:30` -> `01:45`).
  static ({DateTime startAt, DateTime endAt, String logicalDateKey})
      resolveMidnightSafeWindow({
    required String anchorDateKey,
    required String startHhMm,
    required String endHhMm,
    required int rolloverHour,
  }) {
    final s = parseTimeOfDay(startHhMm);
    final e = parseTimeOfDay(endHhMm);
    final base = DateKeys.parse(anchorDateKey);

    var startAt = DateTime(base.year, base.month, base.day, s.hour, s.minute);
    // If start hour is before rolloverHour (e.g. 02:00 sleep on logical day),
    // the wall-clock date of startAt is the next calendar morning.
    if (s.hour < rolloverHour.clamp(0, 6)) {
      startAt = startAt.add(const Duration(days: 1));
    }

    var endAt = DateTime(
      startAt.year,
      startAt.month,
      startAt.day,
      e.hour,
      e.minute,
    );
    if (!endAt.isAfter(startAt)) {
      endAt = endAt.add(const Duration(days: 1));
    }

    final logicalKey = DateKeys.todayKey(startAt, rolloverHour);
    return (startAt: startAt, endAt: endAt, logicalDateKey: logicalKey);
  }

  /// Computes net session seconds (`endAt - startAt - breakMinutes * 60`),
  /// clamped at 0.
  static int computeNetSeconds({
    required DateTime startAt,
    required DateTime endAt,
    int breakMinutes = 0,
  }) {
    final rawSeconds = endAt.difference(startAt).inSeconds;
    final breakSeconds = breakMinutes < 0 ? 0 : breakMinutes * 60;
    final net = rawSeconds - breakSeconds;
    return net < 0 ? 0 : net;
  }

  /// Epley estimated 1RM formula: `weightKg * (1 + reps / 30)` (Section 17.3).
  ///
  /// Matches the reference workbook (`75 kg × 5 reps = 87.5 kg`).
  static double epley1Rm({required double weightKg, required int reps}) {
    if (weightKg <= 0 || reps <= 0) return 0.0;
    if (reps == 1) return weightKg;
    return weightKg * (1.0 + reps / 30.0);
  }
}
