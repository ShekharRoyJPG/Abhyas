import '../../core/utils/date_keys.dart';
import '../../core/utils/exam_date_helper.dart';
import '../models/app_settings.dart';
import '../models/enums.dart';
import '../models/habit.dart';
import 'reminder_planner.dart';
import 'schedule_engine.dart';
import 'scoring_engine.dart';
import 'stats_engine.dart';
import 'streak_engine.dart';

class WidgetConfig {
  const WidgetConfig({
    this.streakWeekHabitId,
    this.heatmapHabitId,
    this.oneTapHabitId,
    this.timerHabitId,
    this.goalTitle = 'Exam Day',
    this.goalDateKey = '2027-05-15',
    this.transparentBackground = false,
  });

  final String? streakWeekHabitId;
  final String? heatmapHabitId;
  final String? oneTapHabitId;
  final String? timerHabitId;
  final String goalTitle;
  final String goalDateKey;
  final bool transparentBackground;
}

/// Pure-Dart builder producing the compact JSON snapshot consumed by all 10
/// Android home-screen widgets (Abhyas Section 9).
abstract final class WidgetSnapshotBuilder {
  static Map<String, dynamic> build({
    required DateTime now,
    required AppSettings settings,
    required List<Habit> habits,
    required Map<String, Category> categoriesById,
    required List<HabitLog> allLogs,
    required WidgetConfig config,
    String? examName,
    String? examDate,
  }) {
    final todayKey = DateKeys.todayKey(now, settings.dayRolloverHour);
    final activeHabits = habits.where((h) => !h.isArchived).toList();

    final logsByHabit = <String, List<HabitLog>>{};
    final logsByHabitAndDate = <String, Map<String, HabitLog>>{};
    final logsByDateAndHabit = <String, Map<String, HabitLog>>{};
    for (final l in allLogs) {
      logsByHabit.putIfAbsent(l.habitId, () => []).add(l);
      logsByHabitAndDate.putIfAbsent(l.habitId, () => {})[l.dateKey] = l;
      logsByDateAndHabit.putIfAbsent(l.dateKey, () => {})[l.habitId] = l;
    }

    var scheduledToday = 0;
    var doneToday = 0;
    var bestStreak = 0;
    final incompleteItems = <Map<String, dynamic>>[];

    for (final h in activeHabits) {
      final hLogs = logsByHabit[h.id] ?? const [];
      final streak = StreakEngine.compute(
        habit: h,
        logs: hLogs,
        todayKey: todayKey,
        globalRule: settings.streakRule,
        weekStartsOn: settings.weekStartsOn,
      );
      if (streak.currentStreak > bestStreak) {
        bestStreak = streak.currentStreak;
      }

      if (!ScheduleEngine.isScheduledOn(h, todayKey) ||
          ScheduleEngine.isPausedOn(h, todayKey)) {
        continue;
      }
      final log = logsByHabitAndDate[h.id]?[todayKey];
      final state = ScheduleEngine.evaluateDay(
        habit: h,
        dateKey: todayKey,
        todayKey: todayKey,
        log: log,
        streakRule: h.streakRuleOverride ?? settings.streakRule,
      );
      if (!state.isNeutral) {
        scheduledToday += 1;
        if (state.countsAsDoneForStreak) {
          doneToday += 1;
        } else if (incompleteItems.length < 5) {
          incompleteItems.add({
            'id': h.id,
            'name': h.name,
            'mode': h.trackingMode.name,
            'value': log?.value ?? 0.0,
            'target': h.targetValue,
            'isDone': false,
            'isNumeric': h.trackingMode == TrackingMode.count ||
                h.trackingMode == TrackingMode.measurement ||
                h.trackingMode == TrackingMode.limit,
          });
        }
      }
    }

    // 3. Streak week (7 day dots)
    final streakHabit = _pickHabit(activeHabits, config.streakWeekHabitId);
    final streakDots = <String>[];
    var streakWeekCount = bestStreak;
    if (streakHabit != null) {
      streakWeekCount = StreakEngine.compute(
        habit: streakHabit,
        logs: logsByHabit[streakHabit.id] ?? const [],
        todayKey: todayKey,
        globalRule: settings.streakRule,
        weekStartsOn: settings.weekStartsOn,
      ).currentStreak;
    }
    for (var i = 6; i >= 0; i--) {
      final dk = DateKeys.addDays(todayKey, -i);
      if (streakHabit != null) {
        final st = ScheduleEngine.evaluateDay(
          habit: streakHabit,
          dateKey: dk,
          todayKey: todayKey,
          log: logsByHabitAndDate[streakHabit.id]?[dk],
          streakRule: streakHabit.streakRuleOverride ?? settings.streakRule,
        );
        if (st.countsAsDoneForStreak) {
          streakDots.add('done');
        } else if (dk == todayKey) {
          streakDots.add('today');
        } else if (st.isNeutral) {
          streakDots.add('rest');
        } else {
          streakDots.add('missed');
        }
      } else {
        final score = ScoringEngine.dailyExecutionScore(
          habits: activeHabits,
          categoriesById: categoriesById,
          logsByHabitId: logsByDateAndHabit[dk] ?? const {},
          dateKey: dk,
          todayKey: todayKey,
          partialCredit: settings.partialCreditScoring,
        );
        if (score >= settings.perfectDayThreshold) {
          streakDots.add('done');
        } else if (dk == todayKey) {
          streakDots.add('today');
        } else {
          streakDots.add('missed');
        }
      }
    }

    // 4. 14-week (98-day) heatmap for chosen habit
    final heatmapHabit = _pickHabit(activeHabits, config.heatmapHabitId);
    final heatmapCells = <int>[];
    var heatmapPct = 0;
    var heatmapStreak = 0;
    if (heatmapHabit != null) {
      final stats = StatsEngine.computeForHabit(
        habit: heatmapHabit,
        logs: logsByHabit[heatmapHabit.id] ?? const [],
        todayKey: todayKey,
        lastNDays: 98,
      );
      heatmapPct = (stats.completionRate * 100).round();
      heatmapStreak = StreakEngine.compute(
        habit: heatmapHabit,
        logs: logsByHabit[heatmapHabit.id] ?? const [],
        todayKey: todayKey,
        globalRule: settings.streakRule,
        weekStartsOn: settings.weekStartsOn,
      ).currentStreak;
      for (var i = 97; i >= 0; i--) {
        final dk = DateKeys.addDays(todayKey, -i);
        final st = ScheduleEngine.evaluateDay(
          habit: heatmapHabit,
          dateKey: dk,
          todayKey: todayKey,
          log: logsByHabitAndDate[heatmapHabit.id]?[dk],
          streakRule: heatmapHabit.streakRuleOverride ?? settings.streakRule,
        );
        heatmapCells.add(
          switch (st) {
            DayState.complete => 3,
            DayState.minimumComplete => 2,
            DayState.partial => 1,
            _ => 0,
          },
        );
      }
    }

    // 5. Weekly bars (7 days)
    final weeklyBars = <int>[];
    var barSum = 0;
    for (var i = 6; i >= 0; i--) {
      final dk = DateKeys.addDays(todayKey, -i);
      final pct = (ScoringEngine.dailyExecutionScore(
                habits: activeHabits,
                categoriesById: categoriesById,
                logsByHabitId: logsByDateAndHabit[dk] ?? const {},
                dateKey: dk,
                todayKey: todayKey,
                partialCredit: settings.partialCreditScoring,
              ) *
              100)
          .round()
          .clamp(0, 100);
      weeklyBars.add(pct);
      barSum += pct;
    }

    // 6. One-tap habit
    final oneTapHabit = _pickHabit(activeHabits, config.oneTapHabitId);
    final oneTapDone = oneTapHabit != null &&
        ScheduleEngine.evaluateDay(
          habit: oneTapHabit,
          dateKey: todayKey,
          todayKey: todayKey,
          log: logsByHabitAndDate[oneTapHabit.id]?[todayKey],
        ).countsAsDoneForStreak;

    // 8. Timer habit
    final timerHabit = _pickHabit(
      activeHabits
          .where(
            (h) =>
                h.trackingMode == TrackingMode.timer ||
                h.trackingMode == TrackingMode.pomodoro,
          )
          .toList(),
      config.timerHabitId,
    );

    // 9. Next reminder
    final planned = ReminderPlanner.plan7DayWindow(
      now: now,
      settings: settings,
      habits: activeHabits,
      logsByHabit: logsByHabit,
    )..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
    final nextRem = planned.firstOrNull;
    String nextRemTime = 'None';
    String nextRemRel = '';
    if (nextRem != null) {
      final hh = nextRem.scheduledAt.hour.toString().padLeft(2, '0');
      final mm = nextRem.scheduledAt.minute.toString().padLeft(2, '0');
      nextRemTime = '$hh:$mm';
      final diffMin = nextRem.scheduledAt.difference(now).inMinutes;
      if (diffMin < 60) {
        nextRemRel = 'in ${diffMin.clamp(1, 59)}m';
      } else {
        nextRemRel = 'in ${(diffMin / 60).round()}h';
      }
    }

    // 10. Goal countdown
    final goalTitle = examName ?? config.goalTitle;
    final goalDate = examDate ?? config.goalDateKey;
    final targetDt = ExamDateHelper.parse(goalDate);
    final todayDt = DateKeys.parse(todayKey);
    final daysLeft = targetDt.difference(todayDt).inDays.clamp(0, 9999);

    return {
      'dateKey': todayKey,
      'doneCount': doneToday,
      'totalCount': scheduledToday,
      'bestStreak': bestStreak,
      'transparentBg': config.transparentBackground,
      'todayItems': incompleteItems,
      'streakWeek': {
        'habitName': streakHabit?.name ?? 'All Habits',
        'streak': streakWeekCount,
        'dots': streakDots,
      },
      'heatmap': {
        'habitName': heatmapHabit?.name ?? 'No Habit',
        'streak': heatmapStreak,
        'completionPct': heatmapPct,
        'cells': heatmapCells,
      },
      'weeklyBars': {
        'values': weeklyBars,
        'avgPct': (barSum / 7).round(),
      },
      'oneTap': {
        'id': oneTapHabit?.id ?? '',
        'name': oneTapHabit?.name ?? 'Pick a habit',
        'isDone': oneTapDone,
      },
      'timer': {
        'id': timerHabit?.id ?? '',
        'name': timerHabit?.name ?? 'No Timer',
        'targetSeconds': (timerHabit?.targetValue ?? 1500).round(),
      },
      'nextReminder': {
        'title': nextRem?.title ?? 'No upcoming reminder',
        'time': nextRemTime,
        'relative': nextRemRel,
        'style': nextRem?.style.name ?? 'notification',
      },
      'goalCountdown': {
        'title': goalTitle,
        'date': goalDate,
        'daysLeft': daysLeft,
      },
    };
  }

  static Habit? _pickHabit(List<Habit> habits, String? preferredId) {
    if (habits.isEmpty) return null;
    if (preferredId != null && preferredId.isNotEmpty) {
      for (final h in habits) {
        if (h.id == preferredId) return h;
      }
    }
    return habits.first;
  }
}
