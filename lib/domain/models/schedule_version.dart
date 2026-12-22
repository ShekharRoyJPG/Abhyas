import 'enums.dart';

/// A versioned schedule rule effective from [effectiveFrom] (`yyyy-MM-dd`).
///
/// Editing a habit's schedule appends a new version so past history is never
/// rewritten (Section 5).
class ScheduleVersion {
  const ScheduleVersion({
    required this.effectiveFrom,
    required this.kind,
    this.weekdaysMask = 127,
    this.timesPerWeek = 3,
    this.timesPerMonth = 24,
    this.everyNDays = 2,
    this.specificDates = const [],
  });

  final String effectiveFrom;
  final ScheduleKind kind;

  /// Bitmask where Monday = bit 0 (`1 << 0 = 1`) .. Sunday = bit 6 (`1 << 6 = 64`).
  final int weekdaysMask;
  final int timesPerWeek;
  final int timesPerMonth;
  final int everyNDays;
  final List<String> specificDates;

  /// Returns whether Dart [weekday] (`DateTime.monday`..`DateTime.sunday`)
  /// is enabled in [weekdaysMask].
  bool includesWeekday(int weekday) {
    final bit = 1 << (weekday - 1);
    return (weekdaysMask & bit) != 0;
  }

  static int maskFromWeekdays(Iterable<int> weekdays) {
    var mask = 0;
    for (final w in weekdays) {
      if (w >= DateTime.monday && w <= DateTime.sunday) {
        mask |= 1 << (w - 1);
      }
    }
    return mask;
  }

  Map<String, dynamic> toJson() => {
        'effectiveFrom': effectiveFrom,
        'kind': kind.name,
        'weekdaysMask': weekdaysMask,
        'timesPerWeek': timesPerWeek,
        'timesPerMonth': timesPerMonth,
        'everyNDays': everyNDays,
        if (specificDates.isNotEmpty) 'specificDates': specificDates,
      };

  factory ScheduleVersion.fromJson(Map<String, dynamic> json) {
    final kindName = json['kind'] as String? ?? 'daily';
    final kind = ScheduleKind.values.firstWhere(
      (e) => e.name == kindName,
      orElse: () => ScheduleKind.daily,
    );
    return ScheduleVersion(
      effectiveFrom: json['effectiveFrom'] as String? ?? '1970-01-01',
      kind: kind,
      weekdaysMask: (json['weekdaysMask'] as num?)?.toInt() ?? 127,
      timesPerWeek: (json['timesPerWeek'] as num?)?.toInt() ?? 3,
      timesPerMonth: (json['timesPerMonth'] as num?)?.toInt() ?? 24,
      everyNDays: (json['everyNDays'] as num?)?.toInt() ?? 2,
      specificDates: (json['specificDates'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }
}
