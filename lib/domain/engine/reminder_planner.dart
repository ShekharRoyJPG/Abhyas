import '../../core/utils/date_keys.dart';
import '../models/app_settings.dart';
import '../models/enums.dart';
import '../models/habit.dart';
import 'schedule_engine.dart';
import 'streak_engine.dart';

class PlannedNotification {
  const PlannedNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.scheduledAt,
    required this.payload,
    this.style = ReminderStyle.notification,
  });

  final int id;
  final String title;
  final String body;
  final DateTime scheduledAt;
  final String payload;
  final ReminderStyle style;
}

class AdaptiveReminderSuggestion {
  const AdaptiveReminderSuggestion({
    required this.habitId,
    required this.reminderId,
    required this.currentMinutes,
    required this.suggestedMinutes,
  });

  final String habitId;
  final String reminderId;
  final int currentMinutes;
  final int suggestedMinutes;
}

class TimeBlockScheduleInput {
  const TimeBlockScheduleInput({
    required this.id,
    required this.title,
    required this.startMinutes,
    required this.daysMask,
  });

  final String id;
  final String title;
  final int startMinutes;
  final int daysMask;
}

class DoubtScheduleInput {
  const DoubtScheduleInput({
    required this.id,
    required this.title,
    required this.reminderMinutes,
    required this.isSolved,
  });

  final String id;
  final String title;
  final int reminderMinutes;
  final bool isSolved;
}

class MockAlertScheduleInput {
  const MockAlertScheduleInput({
    required this.id,
    required this.title,
    required this.reminderMinutes,
    this.daysMask,
    required this.isAlarmMode,
    required this.isCompleted,
  });

  final String id;
  final String title;
  final int reminderMinutes;
  final int? daysMask;
  final bool isAlarmMode;
  final bool isCompleted;
}

/// Pure-Dart 7-day rolling reminder & adaptive suggestion planner (Section 9).
abstract final class ReminderPlanner {
  /// Deterministic 31-bit FNV-1a notification ID.
  static int deterministicId(
    String entityId,
    String reminderId,
    String dateKey,
  ) {
    final input = '$entityId|$reminderId|$dateKey';
    var hash = 0x811c9dc5;
    for (final code in input.codeUnits) {
      hash ^= code;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return hash == 0 ? 1 : hash;
  }

  /// Returns true if [minutesSinceMidnight] falls inside `[start, end]`,
  /// supporting midnight-crossing ranges (e.g. `22:00` to `07:00`).
  static bool isInQuietHours(
    int minutesSinceMidnight,
    int? quietStart,
    int? quietEnd,
  ) {
    if (quietStart == null || quietEnd == null) return false;
    if (quietStart <= quietEnd) {
      return minutesSinceMidnight >= quietStart &&
          minutesSinceMidnight <= quietEnd;
    }
    return minutesSinceMidnight >= quietStart ||
        minutesSinceMidnight <= quietEnd;
  }

  /// Plans a rolling 7-day notification window starting at [now].
  static List<PlannedNotification> plan7DayWindow({
    required DateTime now,
    required AppSettings settings,
    required List<Habit> habits,
    required Map<String, List<HabitLog>> logsByHabit,
    List<TimeBlockScheduleInput> timeBlocks = const [],
    List<DoubtScheduleInput> doubts = const [],
    List<MockAlertScheduleInput> mockAlerts = const [],
    int timeBlockLeadMinutes = 5,
  }) {
    final planned = <PlannedNotification>[];
    final todayKey = DateKeys.todayKey(now, settings.dayRolloverHour);

    for (var dayOffset = 0; dayOffset < 7; dayOffset++) {
      final dateKey = DateKeys.addDays(todayKey, dayOffset);
      final dt = DateKeys.parse(dateKey);
      final weekdayBit = 1 << (dt.weekday - 1);

      for (final habit in habits) {
        if (habit.isArchived) continue;
        if (!ScheduleEngine.isWithinActiveDates(habit, dateKey)) continue;
        if (ScheduleEngine.isPausedOn(habit, dateKey)) continue;

        final todayLog = logsByHabit[habit.id]
            ?.where((l) => l.dateKey == dateKey)
            .firstOrNull;
        final dayState = ScheduleEngine.evaluateDay(
          habit: habit,
          dateKey: dateKey,
          todayKey: todayKey,
          log: todayLog,
        );

        for (final rem in habit.reminders) {
          if (!rem.enabled) continue;
          if (rem.daysMask != null && (rem.daysMask! & weekdayBit) == 0) {
            continue;
          }
          if (rem.daysMask == null &&
              !ScheduleEngine.isScheduledOn(habit, dateKey)) {
            continue;
          }
          final isSmart = rem.smart || rem.style == ReminderStyle.nudge;
          if (isSmart &&
              dayOffset == 0 &&
              (dayState.countsAsDoneForStreak || dayState.isNeutral)) {
            continue;
          }
          if (rem.style != ReminderStyle.alarm &&
              isInQuietHours(
                rem.minutesSinceMidnight,
                settings.quietHoursStart,
                settings.quietHoursEnd,
              )) {
            continue;
          }

          final scheduled = DateTime(
            dt.year,
            dt.month,
            dt.day,
            rem.minutesSinceMidnight ~/ 60,
            rem.minutesSinceMidnight % 60,
          );
          if (!scheduled.isAfter(now)) continue;

          planned.add(
            PlannedNotification(
              id: deterministicId(habit.id, rem.id, dateKey),
              title: habit.name,
              body: habit.cue?.isNotEmpty == true
                  ? habit.cue!
                  : 'Time for ${habit.name}',
              scheduledAt: scheduled,
              payload: 'habit:${habit.id}:$dateKey',
              style: rem.style,
            ),
          );
        }
      }

      // Time-block reminders (Section 16 phase 8)
      for (final block in timeBlocks) {
        if ((block.daysMask & weekdayBit) == 0) continue;
        final remindMin =
            (block.startMinutes - timeBlockLeadMinutes + 1440) % 1440;
        if (isInQuietHours(
          remindMin,
          settings.quietHoursStart,
          settings.quietHoursEnd,
        )) {
          continue;
        }
        final scheduled = DateTime(
          dt.year,
          dt.month,
          dt.day,
          remindMin ~/ 60,
          remindMin % 60,
        );
        if (!scheduled.isAfter(now)) continue;

        planned.add(
          PlannedNotification(
            id: deterministicId('block_${block.id}', 'lead', dateKey),
            title: 'Upcoming: ${block.title}',
            body: 'Starts in $timeBlockLeadMinutes minutes',
            scheduledAt: scheduled,
            payload: 'block:${block.id}:$dateKey',
          ),
        );
      }

      // Unsolved Study Doubts: repeat daily until marked solved.
      for (final doubt in doubts) {
        if (doubt.isSolved) continue;
        if (isInQuietHours(
          doubt.reminderMinutes,
          settings.quietHoursStart,
          settings.quietHoursEnd,
        )) {
          continue;
        }
        final scheduled = DateTime(
          dt.year,
          dt.month,
          dt.day,
          doubt.reminderMinutes ~/ 60,
          doubt.reminderMinutes % 60,
        );
        if (!scheduled.isAfter(now)) continue;

        planned.add(
          PlannedNotification(
            id: deterministicId('doubt_${doubt.id}', 'daily', dateKey),
            title: 'Unsolved Doubt: ${doubt.title}',
            body: 'Review and solve this study doubt',
            scheduledAt: scheduled,
            payload: 'doubt:${doubt.id}:$dateKey',
          ),
        );
      }

      // Priority Mock Test Alerts: Silent or Alarm mode, Every Day or Specific Days.
      for (final alert in mockAlerts) {
        if (alert.isCompleted) continue;
        if (alert.daysMask != null && (alert.daysMask! & weekdayBit) == 0) {
          continue;
        }
        if (!alert.isAlarmMode &&
            isInQuietHours(
              alert.reminderMinutes,
              settings.quietHoursStart,
              settings.quietHoursEnd,
            )) {
          continue;
        }
        final scheduled = DateTime(
          dt.year,
          dt.month,
          dt.day,
          alert.reminderMinutes ~/ 60,
          alert.reminderMinutes % 60,
        );
        if (!scheduled.isAfter(now)) continue;

        planned.add(
          PlannedNotification(
            id: deterministicId('mock_${alert.id}', 'priority', dateKey),
            title: 'Priority Mock: ${alert.title}',
            body: alert.isAlarmMode
                ? 'Mock test alarm — mark completed to stop'
                : 'Time for your priority mock test',
            scheduledAt: scheduled,
            payload: 'mock:${alert.id}:$dateKey',
            style: alert.isAlarmMode
                ? ReminderStyle.alarm
                : ReminderStyle.notification,
          ),
        );
      }
    }

    // Optional single evening nudge for today's at-risk streaks
    final nudgeMin = settings.eveningNudgeTime;
    if (nudgeMin != null &&
        !isInQuietHours(
          nudgeMin,
          settings.quietHoursStart,
          settings.quietHoursEnd,
        )) {
      final todayDt = DateKeys.parse(todayKey);
      final nudgeAt = DateTime(
        todayDt.year,
        todayDt.month,
        todayDt.day,
        nudgeMin ~/ 60,
        nudgeMin % 60,
      );
      if (nudgeAt.isAfter(now)) {
        final atRiskNames = <String>[];
        for (final h in habits) {
          if (h.isArchived) continue;
          final logs = logsByHabit[h.id] ?? const [];
          final todayLog = logs.where((l) => l.dateKey == todayKey).firstOrNull;
          final state = ScheduleEngine.evaluateDay(
            habit: h,
            dateKey: todayKey,
            todayKey: todayKey,
            log: todayLog,
          );
          if (state.countsAsDoneForStreak || state.isNeutral) continue;
          final streak = StreakEngine.compute(
            habit: h,
            logs: logs,
            todayKey: todayKey,
            globalRule: settings.streakRule,
            weekStartsOn: settings.weekStartsOn,
          );
          if (streak.currentStreak >= 1) atRiskNames.add(h.name);
        }

        if (atRiskNames.isNotEmpty) {
          planned.add(
            PlannedNotification(
              id: deterministicId('evening_nudge', 'daily', todayKey),
              title: 'Streaks at risk tonight',
              body: atRiskNames.join(', '),
              scheduledAt: nudgeAt,
              payload: 'nudge:$todayKey',
            ),
          );
        }
      }
    }

    planned.sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
    return planned;
  }

  /// Suggests moving a reminder if >= 14 check-ins have a median completion
  /// time differing by >= 45 minutes (Section 9). Never modifies automatically.
  static AdaptiveReminderSuggestion? computeAdaptiveSuggestion({
    required Habit habit,
    required List<HabitLog> logs,
  }) {
    final enabledReminders =
        habit.reminders.where((r) => r.enabled).toList(growable: false);
    if (enabledReminders.isEmpty) return null;

    final completionMinutes = <int>[];
    for (final l in logs) {
      if (l.completedAt == null) continue;
      if (!ScheduleEngine.isLogComplete(habit, l)) continue;
      final dt = DateTime.fromMillisecondsSinceEpoch(l.completedAt!).toLocal();
      completionMinutes.add(dt.hour * 60 + dt.minute);
    }
    if (completionMinutes.length < 14) return null;

    completionMinutes.sort();
    final medianMin = completionMinutes[completionMinutes.length ~/ 2];

    for (final rem in enabledReminders) {
      final diff = (medianMin - rem.minutesSinceMidnight).abs();
      if (diff >= 45) {
        return AdaptiveReminderSuggestion(
          habitId: habit.id,
          reminderId: rem.id,
          currentMinutes: rem.minutesSinceMidnight,
          suggestedMinutes: medianMin,
        );
      }
    }
    return null;
  }
}
