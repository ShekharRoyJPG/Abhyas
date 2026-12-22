import '../../core/utils/date_keys.dart';
import '../models/habit.dart';
import 'schedule_engine.dart';

enum PillarStatus {
  ready,
  ahead,
  onTrack,
  behind,
}

/// Pure-Dart Daily Execution Score & Perfect-Day Streak engine (Section 17.4).
abstract final class ScoringEngine {
  /// Weighted share `[0.0, 1.0]` of scheduled habits completed on [dateKey].
  ///
  /// Neutral days (skipped, frozen, paused, unscheduled) are excluded.
  static double dailyExecutionScore({
    required List<Habit> habits,
    required Map<String, Category> categoriesById,
    required Map<String, HabitLog> logsByHabitId,
    required String dateKey,
    required String todayKey,
    bool partialCredit = false,
  }) {
    var weightedDone = 0.0;
    var totalWeight = 0.0;

    for (final habit in habits) {
      if (habit.isArchived) continue;
      final log = logsByHabitId[habit.id];
      final state = ScheduleEngine.evaluateDay(
        habit: habit,
        dateKey: dateKey,
        todayKey: todayKey,
        log: log,
      );
      if (state.isNeutral || state == DayState.future) continue;

      final weight = habit.categoryId != null
          ? (categoriesById[habit.categoryId!]?.weight ?? 1.0)
          : 1.0;
      totalWeight += weight;

      if (state == DayState.complete) {
        weightedDone += weight;
      } else if (state == DayState.minimumComplete) {
        weightedDone += partialCredit ? weight * 0.5 : weight;
      } else if (partialCredit) {
        weightedDone += weight * ScheduleEngine.completionFraction(habit, log);
      }
    }

    if (totalWeight <= 0) return 0.0;
    return (weightedDone / totalWeight).clamp(0.0, 1.0);
  }

  /// Consecutive days ending at [todayKey] (or yesterday if today is unfinished)
  /// with `dailyExecutionScore >= threshold`.
  static int perfectDayStreak({
    required List<Habit> habits,
    required Map<String, Category> categoriesById,
    required Map<String, Map<String, HabitLog>> logsByDateAndHabit,
    required String startKey,
    required String todayKey,
    double threshold = 0.80,
    bool partialCredit = false,
  }) {
    if (todayKey.compareTo(startKey) < 0) return 0;

    var streak = 0;
    var cursor = startKey;
    while (cursor.compareTo(todayKey) <= 0) {
      final score = dailyExecutionScore(
        habits: habits,
        categoriesById: categoriesById,
        logsByHabitId: logsByDateAndHabit[cursor] ?? const {},
        dateKey: cursor,
        todayKey: todayKey,
        partialCredit: partialCredit,
      );
      if (score >= threshold) {
        streak += 1;
      } else if (cursor != todayKey) {
        streak = 0;
      }
      cursor = DateKeys.addDays(cursor, 1);
    }
    return streak;
  }

  /// Classifies a pillar/goal progress vs elapsed period share (Section 17.4).
  static PillarStatus classifyPacing({
    required double achievedShare,
    required double elapsedShare,
  }) {
    if (achievedShare >= 1.0) return PillarStatus.ready;
    if (achievedShare >= elapsedShare + 0.05) return PillarStatus.ahead;
    if (achievedShare >= elapsedShare - 0.10) return PillarStatus.onTrack;
    return PillarStatus.behind;
  }
}
