import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/domain/engine/freeze_ledger.dart';
import 'package:habit_tracker/domain/engine/streak_engine.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:habit_tracker/domain/models/schedule_version.dart';
import 'package:habit_tracker/domain/models/streak_rule.dart';

HabitLog _doneLog(String habitId, String dateKey) => HabitLog(
      id: '${habitId}_$dateKey',
      habitId: habitId,
      dateKey: dateKey,
      value: 1,
      targetSnapshot: 1,
    );

void main() {
  const dailyHabit = Habit(
    id: 'h1',
    name: 'Vocab',
    iconKey: 'book',
    colorValue: 0xFF4F46E5,
    startDate: '2027-01-04', // Monday
  );

  group('FreezeLedger', () {
    test('earns, caps, spends, and downgrades overspent freezes', () {
      const rule = StreakRule(
        freezeEarnEveryNCompletions: 3,
        freezeMaxBalance: 1,
      );
      final logs = [
        _doneLog('h1', '2027-01-04'),
        _doneLog('h1', '2027-01-05'),
        _doneLog('h1', '2027-01-06'), // Earns 1 freeze (balance = 1)
        const HabitLog(
          id: 'f1',
          habitId: 'h1',
          dateKey: '2027-01-07',
          status: LogStatus.frozen,
          targetSnapshot: 1,
        ), // Spends 1 (balance = 0)
        const HabitLog(
          id: 'f2',
          habitId: 'h1',
          dateKey: '2027-01-08',
          status: LogStatus.frozen,
          targetSnapshot: 1,
        ), // Overspend -> downgraded to skipped
      ];

      final res = FreezeLedger.replay(habit: dailyHabit, logs: logs, rule: rule);
      expect(res.balance, 0);
      expect(res.downgradedDateKeys, ['2027-01-08']);
      expect(res.resolvedLogsByDate['2027-01-07']?.status, LogStatus.frozen);
      expect(res.resolvedLogsByDate['2027-01-08']?.status, LogStatus.skipped);
    });
  });

  group('StreakEngine', () {
    test('handles skip, freeze, rest allowance, and unfinished today', () {
      const rule = StreakRule(
        allowedRestDaysPerWeek: 1,
        freezeEarnEveryNCompletions: 3,
        freezeMaxBalance: 2,
      );
      final logs = [
        _doneLog('h1', '2027-01-04'), // +1 (streak 1)
        _doneLog('h1', '2027-01-05'), // +1 (streak 2)
        // 2027-01-06 missed -> forgiven by 1 rest day/week!
        _doneLog('h1', '2027-01-07'), // +1 (streak 3, earns 1 freeze)
        const HabitLog(
          id: 's1',
          habitId: 'h1',
          dateKey: '2027-01-08',
          status: LogStatus.skipped,
          targetSnapshot: 1,
        ), // Neutral
      ];

      // Today is 2027-01-09 (unfinished today does not break streak)
      final summary = StreakEngine.compute(
        habit: dailyHabit,
        logs: logs,
        todayKey: '2027-01-09',
        globalRule: rule,
      );

      expect(summary.currentStreak, 3);
      expect(summary.longestStreak, 3);
      expect(summary.totalCompletions, 3);
      expect(summary.freezeBalance, 1);
      expect(summary.forgivenRestDateKeys, {'2027-01-06'});
    });

    test('prompts freeze when yesterday missed on streak >= 3', () {
      const rule = StreakRule(
        allowedRestDaysPerWeek: 0,
        freezeEarnEveryNCompletions: 3,
        freezeMaxBalance: 2,
        autoPromptFreeze: true,
      );
      final logs = [
        _doneLog('h1', '2027-01-04'),
        _doneLog('h1', '2027-01-05'),
        _doneLog('h1', '2027-01-06'), // Earns 1 freeze, streak 3
        // 2027-01-07 missed
      ];

      final summary = StreakEngine.compute(
        habit: dailyHabit,
        logs: logs,
        todayKey: '2027-01-08',
        globalRule: rule,
      );

      expect(summary.currentStreak, 0);
      expect(summary.shouldPromptFreeze, isTrue);
      expect(summary.promptFreezeDateKey, '2027-01-07');
    });

    test('computes timesPerWeek and timesPerMonth streaks', () {
      const weeklyHabit = Habit(
        id: 'w1',
        name: 'Workout',
        iconKey: 'gym',
        colorValue: 0xFF10B981,
        startDate: '2027-01-04', // Monday
        scheduleVersions: [
          ScheduleVersion(
            effectiveFrom: '2027-01-04',
            kind: ScheduleKind.timesPerWeek,
            timesPerWeek: 3,
          ),
        ],
      );

      final logs = [
        _doneLog('w1', '2027-01-04'),
        _doneLog('w1', '2027-01-06'),
        _doneLog('w1', '2027-01-08'), // Week 1 = 3/3 (succeeds)
        _doneLog('w1', '2027-01-11'),
        _doneLog('w1', '2027-01-12'), // Week 2 = 2/3 so far on 2027-01-13
      ];

      final summary = StreakEngine.compute(
        habit: weeklyHabit,
        logs: logs,
        todayKey: '2027-01-13',
        globalRule: const StreakRule(),
      );

      expect(summary.currentStreak, 1); // Week 2 still pending
      expect(summary.periodCompletions, 2);
      expect(summary.periodTarget, 3);
    });

    test('counts partialCreditThreshold toward streak without breaking', () {
      const numericHabit = Habit(
        id: 'n1',
        name: 'PYQs',
        iconKey: 'target',
        colorValue: 0xFF5EEAD4,
        trackingMode: TrackingMode.count,
        targetValue: 50,
        startDate: '2027-01-01',
      );
      final logs = [
        const HabitLog(
          id: 'n1_20270101',
          habitId: 'n1',
          dateKey: '2027-01-01',
          value: 50,
          targetSnapshot: 50,
        ),
        const HabitLog(
          id: 'n1_20270102',
          habitId: 'n1',
          dateKey: '2027-01-02',
          value: 40, // 80% of 50
          targetSnapshot: 50,
        ),
      ];

      final strict = StreakEngine.compute(
        habit: numericHabit,
        logs: logs,
        todayKey: '2027-01-03',
        globalRule: const StreakRule(),
      );
      expect(strict.currentStreak, 0);

      final partialOk = StreakEngine.compute(
        habit: numericHabit,
        logs: logs,
        todayKey: '2027-01-03',
        globalRule: const StreakRule(partialCreditThreshold: 0.80),
      );
      expect(partialOk.currentStreak, 2);
    });
  });
}
