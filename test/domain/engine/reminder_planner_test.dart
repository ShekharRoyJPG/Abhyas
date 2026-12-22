import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/domain/engine/reminder_planner.dart';
import 'package:habit_tracker/domain/models/app_settings.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:habit_tracker/domain/models/streak_rule.dart';

void main() {
  group('ReminderPlanner', () {
    test('deterministicId is stable and non-zero', () {
      final a = ReminderPlanner.deterministicId('h1', 'r1', '2027-01-01');
      final b = ReminderPlanner.deterministicId('h1', 'r1', '2027-01-01');
      final c = ReminderPlanner.deterministicId('h1', 'r1', '2027-01-02');
      expect(a, equals(b));
      expect(a, isNot(equals(c)));
      expect(a, greaterThan(0));
    });

    test('isInQuietHours handles midnight wrap', () {
      expect(ReminderPlanner.isInQuietHours(23 * 60, 22 * 60, 7 * 60), isTrue);
      expect(ReminderPlanner.isInQuietHours(6 * 60, 22 * 60, 7 * 60), isTrue);
      expect(ReminderPlanner.isInQuietHours(12 * 60, 22 * 60, 7 * 60), isFalse);
    });

    test('smart/nudge suppresses completed today, alarm bypasses quiet hours',
        () {
      final now = DateTime(2027, 1, 5, 8, 0);
      const habit = Habit(
        id: 'h1',
        name: 'Quant PYQs',
        iconKey: 'book',
        colorValue: 0xFF5EEAD4,
        startDate: '2027-01-01',
        reminders: [
          ReminderConfig(
            id: 'r_nudge',
            minutesSinceMidnight: 10 * 60,
            style: ReminderStyle.nudge,
            smart: true,
          ),
          ReminderConfig(
            id: 'r_alarm',
            minutesSinceMidnight: 23 * 60, // inside quiet hours 22:00-07:00
            style: ReminderStyle.alarm,
            smart: false,
          ),
        ],
      );

      const settings = AppSettings(
        quietHoursStart: 22 * 60,
        quietHoursEnd: 7 * 60,
      );

      final planned = ReminderPlanner.plan7DayWindow(
        now: now,
        settings: settings,
        habits: const [habit],
        logsByHabit: {
          'h1': const [
            HabitLog(
              id: 'h1_20270105',
              habitId: 'h1',
              dateKey: '2027-01-05',
              value: 1,
              targetSnapshot: 1,
            ),
          ],
        },
      );

      // On day 0 (2027-01-05), r_nudge is suppressed because habit is done;
      // r_alarm still schedules even inside quiet hours.
      final day0Nudges = planned.where(
        (p) => p.scheduledAt.day == 5 && p.style == ReminderStyle.nudge,
      );
      final day0Alarms = planned.where(
        (p) => p.scheduledAt.day == 5 && p.style == ReminderStyle.alarm,
      );
      expect(day0Nudges, isEmpty);
      expect(day0Alarms.length, 1);
    });

    test('schedules unsolved doubts daily and priority mock alerts by mode/days',
        () {
      // 2027-01-05 is a Tuesday (weekday = 2, bit = 1 << 1 = 2)
      final now = DateTime(2027, 1, 5, 8, 0);
      final planned = ReminderPlanner.plan7DayWindow(
        now: now,
        settings: const AppSettings(),
        habits: const [],
        logsByHabit: const {},
        doubts: const [
          DoubtScheduleInput(
            id: 'd1',
            title: 'Trigonometry Q14',
            reminderMinutes: 19 * 60,
            isSolved: false,
          ),
          DoubtScheduleInput(
            id: 'd2',
            title: 'Solved doubt',
            reminderMinutes: 19 * 60,
            isSolved: true,
          ),
        ],
        mockAlerts: const [
          MockAlertScheduleInput(
            id: 'm1',
            title: 'Tier-1 Mock',
            reminderMinutes: 10 * 60,
            daysMask: 2, // Tuesday only
            isAlarmMode: true,
            isCompleted: false,
          ),
          MockAlertScheduleInput(
            id: 'm2',
            title: 'Completed Mock',
            reminderMinutes: 10 * 60,
            daysMask: null,
            isAlarmMode: false,
            isCompleted: true,
          ),
        ],
      );

      final doubtNotifs =
          planned.where((p) => p.payload.startsWith('doubt:')).toList();
      final mockNotifs =
          planned.where((p) => p.payload.startsWith('mock:')).toList();

      expect(doubtNotifs.length, 7); // daily for 7 days for unsolved doubt only
      expect(mockNotifs.length, 1); // Tuesday only in 7-day window
      expect(mockNotifs.single.style, ReminderStyle.alarm);
    });
  });
}
