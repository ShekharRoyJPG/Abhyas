import '../../core/utils/date_keys.dart';
import '../models/enums.dart';
import '../models/habit.dart';
import 'schedule_engine.dart';

class HabitStats {
  const HabitStats({
    required this.completionRate,
    required this.completedCount,
    required this.scheduledCount,
    required this.bestWeekday,
    required this.averageValue,
    required this.totalSeconds,
  });

  final double completionRate;
  final int completedCount;
  final int scheduledCount;
  final int? bestWeekday;
  final double averageValue;
  final int totalSeconds;
}

class PacingProjection {
  const PacingProjection({
    required this.periodElapsedShare,
    required this.goalAchievedShare,
    required this.requiredDailyRate,
    required this.projectedTotal,
  });

  final double periodElapsedShare;
  final double goalAchievedShare;
  final double requiredDailyRate;
  final double projectedTotal;
}

/// Pure-Dart analytics, completion rates, heatmap intensities, and pacing
/// projections (Sections 6 & 17.4).
abstract final class StatsEngine {
  static HabitStats computeForHabit({
    required Habit habit,
    required List<HabitLog> logs,
    required String todayKey,
    int? lastNDays,
  }) {
    final logsByDate = {for (final l in logs) l.dateKey: l};

    final rangeStart = lastNDays != null && lastNDays > 0
        ? DateKeys.addDays(todayKey, -(lastNDays - 1))
        : habit.startDate;
    final start =
        rangeStart.compareTo(habit.startDate) < 0 ? habit.startDate : rangeStart;

    if (todayKey.compareTo(start) < 0) {
      return const HabitStats(
        completionRate: 0,
        completedCount: 0,
        scheduledCount: 0,
        bestWeekday: null,
        averageValue: 0,
        totalSeconds: 0,
      );
    }

    var completed = 0;
    var scheduled = 0;
    var valueSum = 0.0;
    var valueCount = 0;
    var totalSeconds = 0;

    final weekdayDone = List<int>.filled(8, 0);
    final weekdayScheduled = List<int>.filled(8, 0);

    var cursor = start;
    while (cursor.compareTo(todayKey) <= 0) {
      final log = logsByDate[cursor];
      final state = ScheduleEngine.evaluateDay(
        habit: habit,
        dateKey: cursor,
        todayKey: todayKey,
        log: log,
      );

      if (!state.isNeutral && state != DayState.future) {
        // Unfinished today with no log is not counted as missed in past rate,
        // or only counted if logged.
        final isUnfinishedToday =
            cursor == todayKey && state == DayState.partial && log == null;
        if (!isUnfinishedToday) {
          scheduled += 1;
          final wd = DateKeys.parse(cursor).weekday;
          weekdayScheduled[wd] += 1;
          if (state.countsAsDoneForStreak) {
            completed += 1;
            weekdayDone[wd] += 1;
          }
        }
      }

      if (log != null && log.status == LogStatus.normal) {
        valueSum += log.value;
        valueCount += 1;
        if (habit.trackingMode == TrackingMode.timer ||
            habit.trackingMode == TrackingMode.timeRange) {
          totalSeconds += log.value.round();
        }
      }

      cursor = DateKeys.addDays(cursor, 1);
    }

    int? bestWd;
    var bestWdRate = -1.0;
    for (var wd = DateTime.monday; wd <= DateTime.sunday; wd++) {
      if (weekdayScheduled[wd] > 0) {
        final rate = weekdayDone[wd] / weekdayScheduled[wd];
        if (rate > bestWdRate) {
          bestWdRate = rate;
          bestWd = wd;
        }
      }
    }

    return HabitStats(
      completionRate: scheduled > 0 ? completed / scheduled : 0.0,
      completedCount: completed,
      scheduledCount: scheduled,
      bestWeekday: bestWd,
      averageValue: valueCount > 0 ? valueSum / valueCount : 0.0,
      totalSeconds: totalSeconds,
    );
  }

  /// Returns global heatmap intensity `[0.0, 1.0]` per dateKey in `[startKey, endKey]`.
  static Map<String, double> globalHeatmapIntensity({
    required List<Habit> habits,
    required Map<String, Map<String, HabitLog>> logsByHabitAndDate,
    required String startKey,
    required String endKey,
    required String todayKey,
  }) {
    final result = <String, double>{};
    var cursor = startKey;
    while (cursor.compareTo(endKey) <= 0) {
      var scheduled = 0;
      var completed = 0;
      for (final habit in habits) {
        if (habit.isArchived) continue;
        final log = logsByHabitAndDate[habit.id]?[cursor];
        final state = ScheduleEngine.evaluateDay(
          habit: habit,
          dateKey: cursor,
          todayKey: todayKey,
          log: log,
        );
        if (!state.isNeutral && state != DayState.future) {
          scheduled += 1;
          if (state.countsAsDoneForStreak) {
            completed += 1;
          }
        }
      }
      result[cursor] = scheduled > 0 ? completed / scheduled : 0.0;
      cursor = DateKeys.addDays(cursor, 1);
    }
    return result;
  }

  /// Computes pacing and projection for a period goal (Section 17.4).
  static PacingProjection computePacing({
    required double achieved,
    required double goal,
    required int elapsedDays,
    required int totalDays,
  }) {
    if (totalDays <= 0 || goal <= 0) {
      return const PacingProjection(
        periodElapsedShare: 0,
        goalAchievedShare: 0,
        requiredDailyRate: 0,
        projectedTotal: 0,
      );
    }
    final clampedElapsed = elapsedDays.clamp(0, totalDays);
    final remainingDays = totalDays - clampedElapsed;
    final remainingGoal = (goal - achieved).clamp(0.0, double.infinity);

    final currentDailyRate = clampedElapsed > 0 ? achieved / clampedElapsed : 0.0;
    final requiredRate =
        remainingDays > 0 ? remainingGoal / remainingDays : remainingGoal;

    return PacingProjection(
      periodElapsedShare: clampedElapsed / totalDays,
      goalAchievedShare: (achieved / goal).clamp(0.0, 2.0),
      requiredDailyRate: requiredRate,
      projectedTotal: currentDailyRate * totalDays,
    );
  }
}
