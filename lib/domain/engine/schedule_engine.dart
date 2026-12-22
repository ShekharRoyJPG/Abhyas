import '../../core/utils/date_keys.dart';
import '../models/enums.dart';
import '../models/habit.dart';
import '../models/schedule_version.dart';
import '../models/streak_rule.dart';

/// Day-level evaluation state for a habit (Section 6 + 17.10).
enum DayState {
  complete,
  minimumComplete,
  partial,
  skipped,
  frozen,
  missed,
  unscheduled,
  paused,
  future,
}

extension DayStateX on DayState {
  /// Neutral states never break a streak, never count as completions,
  /// and are excluded from the completion-rate denominator (Section 6).
  bool get isNeutral =>
      this == DayState.skipped ||
      this == DayState.frozen ||
      this == DayState.paused ||
      this == DayState.unscheduled;

  bool get countsAsDoneForStreak =>
      this == DayState.complete || this == DayState.minimumComplete;
}

/// Pure-Dart schedule & completion evaluation engine (Sections 6, 15, 17.2).
abstract final class ScheduleEngine {
  /// Returns the active [ScheduleVersion] for [habit] on [dateKey].
  static ScheduleVersion activeVersionFor(Habit habit, String dateKey) {
    if (habit.scheduleVersions.isEmpty) {
      return ScheduleVersion(
        effectiveFrom: habit.startDate,
        kind: ScheduleKind.daily,
      );
    }

    final sorted = [...habit.scheduleVersions]
      ..sort((a, b) => a.effectiveFrom.compareTo(b.effectiveFrom));

    ScheduleVersion? match;
    for (final v in sorted) {
      if (v.effectiveFrom.compareTo(dateKey) <= 0) {
        match = v;
      } else {
        break;
      }
    }
    return match ?? sorted.first;
  }

  /// Returns true if [dateKey] falls inside [habit]'s `[startDate, endDate]`
  /// active window.
  static bool isWithinActiveDates(Habit habit, String dateKey) {
    if (dateKey.compareTo(habit.startDate) < 0) return false;
    if (habit.endDate != null && dateKey.compareTo(habit.endDate!) > 0) {
      return false;
    }
    return true;
  }

  /// Returns true if [dateKey] falls inside [habit]'s pause/vacation window.
  static bool isPausedOn(Habit habit, String dateKey) {
    final from = habit.pausedFrom;
    final until = habit.pausedUntil;
    if (from == null && until == null) return false;
    if (from != null && dateKey.compareTo(from) < 0) return false;
    if (until != null && dateKey.compareTo(until) > 0) return false;
    return true;
  }

  /// Returns true if [habit] is scheduled on [dateKey] (ignoring pause).
  static bool isScheduledOn(Habit habit, String dateKey) {
    if (!isWithinActiveDates(habit, dateKey)) return false;

    final version = activeVersionFor(habit, dateKey);
    final date = DateKeys.parse(dateKey);

    switch (version.kind) {
      case ScheduleKind.daily:
      case ScheduleKind.timesPerWeek:
      case ScheduleKind.timesPerMonth:
        return true;
      case ScheduleKind.weekdays:
        return version.includesWeekday(date.weekday);
      case ScheduleKind.everyNDays:
        final anchorStr = version.effectiveFrom.compareTo(habit.startDate) >= 0
            ? version.effectiveFrom
            : habit.startDate;
        final anchor = DateKeys.parse(anchorStr);
        final diffDays = DateTime(date.year, date.month, date.day)
            .difference(DateTime(anchor.year, anchor.month, anchor.day))
            .inDays;
        final interval = version.everyNDays < 1 ? 1 : version.everyNDays;
        return diffDays >= 0 && (diffDays % interval) == 0;
      case ScheduleKind.specificDates:
        return version.specificDates.contains(dateKey);
    }
  }

  /// Returns the number of days in the month of `year`/`month` (1..12).
  static int daysInMonth(int year, int month) {
    // Day 0 of next month is the last day of `month`.
    return DateTime(year, month + 1, 0).day;
  }

  /// Clamps a monthly goal (e.g. 30 days) to the actual number of days in
  /// `year`/`month` (e.g. 28 in Feb, 29 in leap Feb) per Section 17.2.
  static int effectiveMonthlyGoal(int rawGoalDays, int year, int month) {
    if (rawGoalDays <= 0) return 0;
    final maxDays = daysInMonth(year, month);
    return rawGoalDays > maxDays ? maxDays : rawGoalDays;
  }

  /// Computes the annual goal for a habit by summing clamped monthly goals
  /// across all 12 months of [year] (e.g., 15 habits * 365? Or 30-day goal -> 360?
  /// For the SSC workbook: 30-day goal becomes 28 in Feb -> 363 in non-leap year).
  static int annualGoalForMonthlyTarget(int rawGoalDays, int year) {
    var total = 0;
    for (var m = 1; m <= 12; m++) {
      total += effectiveMonthlyGoal(rawGoalDays, year, m);
    }
    return total;
  }

  /// Evaluates the [DayState] of [habit] on [dateKey] relative to [todayKey].
  static DayState evaluateDay({
    required Habit habit,
    required String dateKey,
    required String todayKey,
    HabitLog? log,
    StreakRule? streakRule,
  }) {
    if (dateKey.compareTo(todayKey) > 0) {
      return DayState.future;
    }
    if (!isWithinActiveDates(habit, dateKey)) {
      return DayState.unscheduled;
    }
    if (isPausedOn(habit, dateKey)) {
      return DayState.paused;
    }
    if (!isScheduledOn(habit, dateKey)) {
      return DayState.unscheduled;
    }

    if (log == null) {
      // Unfinished today never counts as missed until the day ends (Section 6).
      return dateKey == todayKey ? DayState.partial : DayState.missed;
    }

    if (log.status == LogStatus.skipped) return DayState.skipped;
    if (log.status == LogStatus.frozen) return DayState.frozen;

    if (isLogComplete(habit, log)) {
      return DayState.complete;
    }

    if (habit.minimumVersion != null &&
        log.directionSnapshot == GoalDirection.atLeast &&
        log.value >= habit.minimumVersion!.targetValue &&
        habit.minimumVersion!.targetValue > 0) {
      return DayState.minimumComplete;
    }

    final partialThreshold = streakRule?.partialCreditThreshold;
    if (partialThreshold != null &&
        partialThreshold > 0 &&
        partialThreshold < 1.0 &&
        log.directionSnapshot == GoalDirection.atLeast &&
        log.targetSnapshot > 0 &&
        log.value >= log.targetSnapshot * partialThreshold) {
      return DayState.minimumComplete;
    }

    if (log.value > 0 ||
        (log.checklistState.values.any((v) => v)) ||
        (log.textValue != null && log.textValue!.trim().isNotEmpty)) {
      return DayState.partial;
    }

    return dateKey == todayKey ? DayState.partial : DayState.missed;
  }

  /// Evaluates whether [log] satisfies [habit]'s target for any of the 13 modes.
  static bool isLogComplete(Habit habit, HabitLog log) {
    if (log.status != LogStatus.normal) return false;

    switch (habit.trackingMode) {
      case TrackingMode.checkbox:
        return log.value >= 1.0;

      case TrackingMode.count:
      case TrackingMode.timer:
      case TrackingMode.timeRange:
      case TrackingMode.pomodoro:
      case TrackingMode.quit:
      case TrackingMode.linked:
        return _compareValue(
          value: log.value,
          target: log.targetSnapshot,
          direction: log.directionSnapshot,
        );

      case TrackingMode.limit:
        // Limit habits are atMost: a log row must exist and value <= target.
        return log.value <= log.targetSnapshot;

      case TrackingMode.measurement:
        if (habit.measurementRange != null) {
          return habit.measurementRange!.contains(log.value);
        }
        if (log.targetSnapshot > 0) {
          return _compareValue(
            value: log.value,
            target: log.targetSnapshot,
            direction: log.directionSnapshot,
          );
        }
        return true;

      case TrackingMode.rating:
        final rating = log.rating ?? log.value.round();
        if (rating <= 0) return false;
        return log.targetSnapshot <= 0 ? true : rating >= log.targetSnapshot;

      case TrackingMode.checklist:
        if (habit.checklistItems.isEmpty) {
          return log.value >= 1.0;
        }
        final checkedCount = habit.checklistItems
            .where((item) => log.checklistState[item.id] == true)
            .length;
        final required = log.targetSnapshot > 0 &&
                log.targetSnapshot <= habit.checklistItems.length
            ? log.targetSnapshot.ceil()
            : habit.checklistItems.length;
        return checkedCount >= required;

      case TrackingMode.choice:
        return log.choiceKey != null && log.choiceKey!.isNotEmpty;

      case TrackingMode.text:
        return log.textValue != null && log.textValue!.trim().isNotEmpty;
    }
  }

  /// Returns completion fraction `[0.0, 1.0]` for partial-credit scoring (17.4).
  static double completionFraction(Habit habit, HabitLog? log) {
    if (log == null || log.status != LogStatus.normal) return 0.0;
    if (isLogComplete(habit, log)) return 1.0;

    switch (habit.trackingMode) {
      case TrackingMode.count:
      case TrackingMode.timer:
      case TrackingMode.timeRange:
      case TrackingMode.pomodoro:
      case TrackingMode.linked:
        if (log.directionSnapshot == GoalDirection.atMost ||
            log.targetSnapshot <= 0) {
          return 0.0;
        }
        return (log.value / log.targetSnapshot).clamp(0.0, 1.0);
      case TrackingMode.checklist:
        if (habit.checklistItems.isEmpty) return 0.0;
        final checked = habit.checklistItems
            .where((i) => log.checklistState[i.id] == true)
            .length;
        return (checked / habit.checklistItems.length).clamp(0.0, 1.0);
      default:
        return 0.0;
    }
  }

  static bool _compareValue({
    required double value,
    required double target,
    required GoalDirection direction,
  }) {
    return switch (direction) {
      GoalDirection.atLeast => value >= target,
      GoalDirection.atMost => value <= target,
    };
  }
}
