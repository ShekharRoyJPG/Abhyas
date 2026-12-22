/// Pure Dart local date-key (`yyyy-MM-dd`) helpers.
///
/// All habit and session logic operates on logical local date keys rather than
/// raw UTC instants, so results are invariant across timezone/DST changes.
abstract final class DateKeys {
  /// Formats a calendar date as `yyyy-MM-dd`.
  static String format(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Parses a `yyyy-MM-dd` string into a local [DateTime] at midnight.
  static DateTime parse(String dateKey) {
    final parts = dateKey.split('-');
    if (parts.length != 3) {
      throw FormatException('Invalid dateKey format: $dateKey');
    }
    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  /// Returns the logical today `yyyy-MM-dd` given [now] and [rolloverHour] (0–6).
  ///
  /// When the local hour is before [rolloverHour], the instant still belongs
  /// to yesterday's logical day (Section 5 & 17.7).
  static String todayKey(DateTime now, int rolloverHour) {
    final clampedRollover = rolloverHour.clamp(0, 6);
    final logical = now.hour < clampedRollover
        ? DateTime(now.year, now.month, now.day - 1)
        : DateTime(now.year, now.month, now.day);
    return format(logical);
  }

  /// Adds [days] calendar days to a `yyyy-MM-dd` key safely across DST.
  static String addDays(String dateKey, int days) {
    final dt = parse(dateKey);
    return format(DateTime(dt.year, dt.month, dt.day + days));
  }
}
