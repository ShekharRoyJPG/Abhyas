import '../../core/utils/date_keys.dart';
import '../models/enums.dart';
import '../models/habit.dart';
import '../models/streak_rule.dart';
import 'freeze_ledger.dart';
import 'schedule_engine.dart';

class StreakSummary {
  const StreakSummary({
    required this.currentStreak,
    required this.longestStreak,
    required this.totalCompletions,
    required this.freezeBalance,
    required this.forgivenRestDateKeys,
    required this.shouldPromptFreeze,
    this.promptFreezeDateKey,
    this.periodCompletions = 0,
    this.periodTarget = 0,
  });

  final int currentStreak;
  final int longestStreak;
  final int totalCompletions;
  final int freezeBalance;
  final Set<String> forgivenRestDateKeys;
  final bool shouldPromptFreeze;
  final String? promptFreezeDateKey;

  /// For `timesPerWeek` / `timesPerMonth`, completions in the current period.
  final int periodCompletions;
  final int periodTarget;
}

/// Pure-Dart streak calculation engine (Sections 6 & 17.2).
abstract final class StreakEngine {
  static StreakSummary compute({
    required Habit habit,
    required List<HabitLog> logs,
    required String todayKey,
    required StreakRule globalRule,
    int weekStartsOn = DateTime.monday,
  }) {
    final rule = habit.streakRuleOverride ?? globalRule;
    final ledger = FreezeLedger.replay(habit: habit, logs: logs, rule: rule);
    final resolvedLogs = ledger.resolvedLogsByDate;

    final activeVersionOnToday = ScheduleEngine.activeVersionFor(habit, todayKey);
    if (activeVersionOnToday.kind == ScheduleKind.timesPerWeek) {
      return _computeWeeklyTargetStreak(
        habit: habit,
        resolvedLogs: resolvedLogs,
        todayKey: todayKey,
        rule: rule,
        weekStartsOn: weekStartsOn,
        freezeBalance: ledger.balance,
      );
    }
    if (activeVersionOnToday.kind == ScheduleKind.timesPerMonth) {
      return _computeMonthlyTargetStreak(
        habit: habit,
        resolvedLogs: resolvedLogs,
        todayKey: todayKey,
        rule: rule,
        freezeBalance: ledger.balance,
      );
    }

    return _computeDailyOrWeekdayStreak(
      habit: habit,
      resolvedLogs: resolvedLogs,
      todayKey: todayKey,
      rule: rule,
      weekStartsOn: weekStartsOn,
      freezeBalance: ledger.balance,
    );
  }

  static StreakSummary _computeDailyOrWeekdayStreak({
    required Habit habit,
    required Map<String, HabitLog> resolvedLogs,
    required String todayKey,
    required StreakRule rule,
    required int weekStartsOn,
    required int freezeBalance,
  }) {
    final start = habit.startDate;
    if (todayKey.compareTo(start) < 0) {
      return StreakSummary(
        currentStreak: 0,
        longestStreak: 0,
        totalCompletions: 0,
        freezeBalance: freezeBalance,
        forgivenRestDateKeys: const {},
        shouldPromptFreeze: false,
      );
    }

    final forgivenRestDays = <String>{};
    final restAllowance = rule.allowedRestDaysPerWeek.clamp(0, 3);

    var runningStreak = 0;
    var longestStreak = 0;
    var totalCompletions = 0;

    String? currentWeekKey;
    var restUsedInWeek = 0;

    String? lastMissedDateKey;
    var streakBeforeLastMissed = 0;

    var cursor = start;
    while (cursor.compareTo(todayKey) <= 0) {
      final wk = _weekStartKey(cursor, weekStartsOn);
      if (wk != currentWeekKey) {
        currentWeekKey = wk;
        restUsedInWeek = 0;
      }

      final state = ScheduleEngine.evaluateDay(
        habit: habit,
        dateKey: cursor,
        todayKey: todayKey,
        log: resolvedLogs[cursor],
        streakRule: rule,
      );

      if (state.countsAsDoneForStreak) {
        totalCompletions += 1;
        runningStreak += 1;
        if (runningStreak > longestStreak) {
          longestStreak = runningStreak;
        }
      } else if (state.isNeutral) {
        // Neutral states preserve runningStreak without incrementing it.
      } else if (state == DayState.missed) {
        if (restUsedInWeek < restAllowance) {
          restUsedInWeek += 1;
          forgivenRestDays.add(cursor);
        } else {
          lastMissedDateKey = cursor;
          streakBeforeLastMissed = runningStreak;
          runningStreak = 0;
        }
      } else if (state == DayState.partial) {
        // Unfinished today does not break runningStreak; past partial breaks it.
        if (cursor != todayKey) {
          lastMissedDateKey = cursor;
          streakBeforeLastMissed = runningStreak;
          runningStreak = 0;
        }
      }

      cursor = DateKeys.addDays(cursor, 1);
    }

    final yesterdayKey = DateKeys.addDays(todayKey, -1);
    final shouldPrompt = rule.autoPromptFreeze &&
        freezeBalance > 0 &&
        lastMissedDateKey == yesterdayKey &&
        streakBeforeLastMissed >= 3;

    return StreakSummary(
      currentStreak: runningStreak,
      longestStreak: longestStreak,
      totalCompletions: totalCompletions,
      freezeBalance: freezeBalance,
      forgivenRestDateKeys: forgivenRestDays,
      shouldPromptFreeze: shouldPrompt,
      promptFreezeDateKey: shouldPrompt ? lastMissedDateKey : null,
    );
  }

  static StreakSummary _computeWeeklyTargetStreak({
    required Habit habit,
    required Map<String, HabitLog> resolvedLogs,
    required String todayKey,
    required StreakRule rule,
    required int weekStartsOn,
    required int freezeBalance,
  }) {
    if (todayKey.compareTo(habit.startDate) < 0) {
      return StreakSummary(
        currentStreak: 0,
        longestStreak: 0,
        totalCompletions: 0,
        freezeBalance: freezeBalance,
        forgivenRestDateKeys: const {},
        shouldPromptFreeze: false,
      );
    }

    final firstWeekStart = _weekStartKey(habit.startDate, weekStartsOn);
    final currentWeekStart = _weekStartKey(todayKey, weekStartsOn);

    var running = 0;
    var longest = 0;
    var total = 0;
    var currentWeekDone = 0;
    var currentWeekTarget = 0;

    var wkStart = firstWeekStart;
    while (wkStart.compareTo(currentWeekStart) <= 0) {
      final wkEnd = DateKeys.addDays(wkStart, 6);
      final isCurrentWeek = wkStart == currentWeekStart;

      var doneCount = 0;
      var cursor = wkStart;
      while (cursor.compareTo(wkEnd) <= 0 && cursor.compareTo(todayKey) <= 0) {
        final state = ScheduleEngine.evaluateDay(
          habit: habit,
          dateKey: cursor,
          todayKey: todayKey,
          log: resolvedLogs[cursor],
          streakRule: rule,
        );
        if (state.countsAsDoneForStreak) {
          doneCount += 1;
          total += 1;
        }
        cursor = DateKeys.addDays(cursor, 1);
      }

      final versionRef = wkEnd.compareTo(todayKey) <= 0 ? wkEnd : todayKey;
      final target =
          ScheduleEngine.activeVersionFor(habit, versionRef).timesPerWeek;

      if (isCurrentWeek) {
        currentWeekDone = doneCount;
        currentWeekTarget = target;
        if (doneCount >= target) {
          running += 1;
          if (running > longest) longest = running;
        } else {
          final remainingDays = _daysRemainingInWeek(todayKey, wkEnd);
          if (doneCount + remainingDays < target) {
            running = 0;
          }
        }
      } else {
        if (doneCount >= target) {
          running += 1;
          if (running > longest) longest = running;
        } else {
          running = 0;
        }
      }

      wkStart = DateKeys.addDays(wkStart, 7);
    }

    return StreakSummary(
      currentStreak: running,
      longestStreak: longest,
      totalCompletions: total,
      freezeBalance: freezeBalance,
      forgivenRestDateKeys: const {},
      shouldPromptFreeze: false,
      periodCompletions: currentWeekDone,
      periodTarget: currentWeekTarget,
    );
  }

  static StreakSummary _computeMonthlyTargetStreak({
    required Habit habit,
    required Map<String, HabitLog> resolvedLogs,
    required String todayKey,
    required StreakRule rule,
    required int freezeBalance,
  }) {
    if (todayKey.compareTo(habit.startDate) < 0) {
      return StreakSummary(
        currentStreak: 0,
        longestStreak: 0,
        totalCompletions: 0,
        freezeBalance: freezeBalance,
        forgivenRestDateKeys: const {},
        shouldPromptFreeze: false,
      );
    }

    final startDt = DateKeys.parse(habit.startDate);
    final todayDt = DateKeys.parse(todayKey);

    var y = startDt.year;
    var m = startDt.month;

    var running = 0;
    var longest = 0;
    var total = 0;
    var currentMonthDone = 0;
    var currentMonthTarget = 0;

    while (y < todayDt.year || (y == todayDt.year && m <= todayDt.month)) {
      final isCurrentMonth = y == todayDt.year && m == todayDt.month;
      final daysCount = ScheduleEngine.daysInMonth(y, m);
      final monthStart = DateKeys.format(DateTime(y, m, 1));
      final monthEnd = DateKeys.format(DateTime(y, m, daysCount));

      var doneCount = 0;
      var cursor = monthStart;
      while (cursor.compareTo(monthEnd) <= 0 &&
          cursor.compareTo(todayKey) <= 0) {
        final state = ScheduleEngine.evaluateDay(
          habit: habit,
          dateKey: cursor,
          todayKey: todayKey,
          log: resolvedLogs[cursor],
          streakRule: rule,
        );
        if (state.countsAsDoneForStreak) {
          doneCount += 1;
          total += 1;
        }
        cursor = DateKeys.addDays(cursor, 1);
      }

      final refDate = monthEnd.compareTo(todayKey) <= 0 ? monthEnd : todayKey;
      final rawTarget =
          ScheduleEngine.activeVersionFor(habit, refDate).timesPerMonth;
      final target = ScheduleEngine.effectiveMonthlyGoal(rawTarget, y, m);

      if (isCurrentMonth) {
        currentMonthDone = doneCount;
        currentMonthTarget = target;
        if (doneCount >= target) {
          running += 1;
          if (running > longest) longest = running;
        } else {
          final remainingDays = daysCount - todayDt.day + 1;
          if (doneCount + remainingDays < target) {
            running = 0;
          }
        }
      } else {
        if (doneCount >= target) {
          running += 1;
          if (running > longest) longest = running;
        } else {
          running = 0;
        }
      }

      m += 1;
      if (m > 12) {
        m = 1;
        y += 1;
      }
    }

    return StreakSummary(
      currentStreak: running,
      longestStreak: longest,
      totalCompletions: total,
      freezeBalance: freezeBalance,
      forgivenRestDateKeys: const {},
      shouldPromptFreeze: false,
      periodCompletions: currentMonthDone,
      periodTarget: currentMonthTarget,
    );
  }

  static String _weekStartKey(String dateKey, int weekStartsOn) {
    final dt = DateKeys.parse(dateKey);
    final diff = (dt.weekday - weekStartsOn + 7) % 7;
    return DateKeys.format(DateTime(dt.year, dt.month, dt.day - diff));
  }

  static int _daysRemainingInWeek(String todayKey, String wkEnd) {
    final t = DateKeys.parse(todayKey);
    final e = DateKeys.parse(wkEnd);
    return e.difference(t).inDays + 1;
  }
}
