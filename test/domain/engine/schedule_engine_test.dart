import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/core/utils/date_keys.dart';
import 'package:habit_tracker/domain/engine/schedule_engine.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:habit_tracker/domain/models/schedule_version.dart';
import 'package:habit_tracker/domain/models/streak_rule.dart';

void main() {
  group('DateKeys.todayKey', () {
    test('respects dayRolloverHour for night-owl hours', () {
      expect(
        DateKeys.todayKey(DateTime(2027, 1, 10, 1, 30), 4),
        '2027-01-09',
      );
      expect(
        DateKeys.todayKey(DateTime(2027, 1, 10, 4, 0), 4),
        '2027-01-10',
      );
      expect(
        DateKeys.todayKey(DateTime(2027, 1, 10, 5, 59), 6),
        '2027-01-09',
      );
    });
  });

  group('ScheduleEngine scheduling & monthly clamping', () {
    test('clamps monthly goal to days in month (Feb 28 vs leap Feb 29)', () {
      expect(ScheduleEngine.effectiveMonthlyGoal(30, 2027, 2), 28);
      expect(ScheduleEngine.effectiveMonthlyGoal(30, 2028, 2), 29);
      expect(ScheduleEngine.effectiveMonthlyGoal(30, 2027, 4), 30);
      expect(ScheduleEngine.effectiveMonthlyGoal(30, 2027, 1), 30);
      expect(ScheduleEngine.annualGoalForMonthlyTarget(30, 2027), 358);
    });

    test('uses versioned schedules without rewriting history', () {
      final habit = Habit(
        id: 'h1',
        name: 'Study',
        iconKey: 'book',
        colorValue: 0xFF4F46E5,
        startDate: '2027-01-01',
        scheduleVersions: [
          const ScheduleVersion(
            effectiveFrom: '2027-01-01',
            kind: ScheduleKind.daily,
          ),
          ScheduleVersion(
            effectiveFrom: '2027-01-10',
            kind: ScheduleKind.weekdays,
            weekdaysMask: ScheduleVersion.maskFromWeekdays([DateTime.monday]),
          ),
        ],
      );

      // 2027-01-05 is Tuesday -> scheduled under v1 (daily)
      expect(ScheduleEngine.isScheduledOn(habit, '2027-01-05'), isTrue);
      // 2027-01-12 is Tuesday -> unscheduled under v2 (Mondays only)
      expect(ScheduleEngine.isScheduledOn(habit, '2027-01-12'), isFalse);
      // 2027-01-11 is Monday -> scheduled under v2
      expect(ScheduleEngine.isScheduledOn(habit, '2027-01-11'), isTrue);
    });

    test('respects startDate, endDate, pause range, and everyNDays', () {
      final habit = Habit(
        id: 'h2',
        name: 'Interval',
        iconKey: 'bolt',
        colorValue: 0xFF10B981,
        startDate: '2027-01-05',
        endDate: '2027-01-15',
        pausedFrom: '2027-01-09',
        pausedUntil: '2027-01-10',
        scheduleVersions: const [
          ScheduleVersion(
            effectiveFrom: '2027-01-05',
            kind: ScheduleKind.everyNDays,
            everyNDays: 2,
          ),
        ],
      );

      expect(ScheduleEngine.isScheduledOn(habit, '2027-01-04'), isFalse);
      expect(ScheduleEngine.isScheduledOn(habit, '2027-01-05'), isTrue);
      expect(ScheduleEngine.isScheduledOn(habit, '2027-01-06'), isFalse);
      expect(ScheduleEngine.isScheduledOn(habit, '2027-01-07'), isTrue);
      expect(ScheduleEngine.isScheduledOn(habit, '2027-01-16'), isFalse);

      expect(
        ScheduleEngine.evaluateDay(
          habit: habit,
          dateKey: '2027-01-09',
          todayKey: '2027-01-12',
        ),
        DayState.paused,
      );
    });
  });

  group('ScheduleEngine 13 tracking modes & minimumVersion', () {
    test('evaluates limit (atMost) requires a log row', () {
      const habit = Habit(
        id: 'limit-1',
        name: 'Social Media',
        iconKey: 'phone',
        colorValue: 0xFFEF4444,
        trackingMode: TrackingMode.limit,
        goalDirection: GoalDirection.atMost,
        targetValue: 30,
        startDate: '2027-01-01',
      );

      expect(
        ScheduleEngine.evaluateDay(
          habit: habit,
          dateKey: '2027-01-01',
          todayKey: '2027-01-02',
          log: null,
        ),
        DayState.missed,
      );

      expect(
        ScheduleEngine.evaluateDay(
          habit: habit,
          dateKey: '2027-01-01',
          todayKey: '2027-01-02',
          log: const HabitLog(
            id: 'l1',
            habitId: 'limit-1',
            dateKey: '2027-01-01',
            value: 0,
            targetSnapshot: 30,
            directionSnapshot: GoalDirection.atMost,
          ),
        ),
        DayState.complete,
      );
    });

    test('evaluates checklist, choice, text, rating, measurement, and minimumVersion',
        () {
      const checklistHabit = Habit(
        id: 'chk',
        name: 'Top 3',
        iconKey: 'list',
        colorValue: 0xFF3B82F6,
        trackingMode: TrackingMode.checklist,
        targetValue: 3,
        startDate: '2027-01-01',
        checklistItems: [
          ChecklistItemDef(id: 'a', label: 'A'),
          ChecklistItemDef(id: 'b', label: 'B'),
          ChecklistItemDef(id: 'c', label: 'C'),
        ],
      );
      expect(
        ScheduleEngine.isLogComplete(
          checklistHabit,
          const HabitLog(
            id: 'l',
            habitId: 'chk',
            dateKey: '2027-01-01',
            targetSnapshot: 3,
            checklistState: {'a': true, 'b': true, 'c': true},
          ),
        ),
        isTrue,
      );

      const choiceHabit = Habit(
        id: 'ch',
        name: 'Split',
        iconKey: 'gym',
        colorValue: 0xFF3B82F6,
        trackingMode: TrackingMode.choice,
        startDate: '2027-01-01',
      );
      expect(
        ScheduleEngine.isLogComplete(
          choiceHabit,
          const HabitLog(
            id: 'l',
            habitId: 'ch',
            dateKey: '2027-01-01',
            targetSnapshot: 1,
            choiceKey: 'push',
          ),
        ),
        isTrue,
      );

      const textHabit = Habit(
        id: 'txt',
        name: 'Priority',
        iconKey: 'edit',
        colorValue: 0xFF3B82F6,
        trackingMode: TrackingMode.text,
        startDate: '2027-01-01',
      );
      expect(
        ScheduleEngine.isLogComplete(
          textHabit,
          const HabitLog(
            id: 'l',
            habitId: 'txt',
            dateKey: '2027-01-01',
            targetSnapshot: 1,
            textValue: 'Revise Geometry',
          ),
        ),
        isTrue,
      );

      const ratingHabit = Habit(
        id: 'rat',
        name: 'Focus',
        iconKey: 'star',
        colorValue: 0xFF3B82F6,
        trackingMode: TrackingMode.rating,
        targetValue: 3,
        startDate: '2027-01-01',
      );
      expect(
        ScheduleEngine.isLogComplete(
          ratingHabit,
          const HabitLog(
            id: 'l',
            habitId: 'rat',
            dateKey: '2027-01-01',
            targetSnapshot: 3,
            rating: 4,
          ),
        ),
        isTrue,
      );

      const minVersionHabit = Habit(
        id: 'pyq',
        name: 'PYQs',
        iconKey: 'book',
        colorValue: 0xFF3B82F6,
        trackingMode: TrackingMode.count,
        targetValue: 50,
        startDate: '2027-01-01',
        minimumVersion: MinimumVersion(targetValue: 10, label: '10 PYQs'),
      );
      expect(
        ScheduleEngine.evaluateDay(
          habit: minVersionHabit,
          dateKey: '2027-01-01',
          todayKey: '2027-01-02',
          log: const HabitLog(
            id: 'l',
            habitId: 'pyq',
            dateKey: '2027-01-01',
            value: 15,
            targetSnapshot: 50,
          ),
        ),
        DayState.minimumComplete,
      );
    });

    test('evaluates specificDates schedule and backdated log marker', () {
      const specificHabit = Habit(
        id: 'spec',
        name: 'Mock Exam',
        iconKey: 'target',
        colorValue: 0xFF5EEAD4,
        startDate: '2027-01-01',
        scheduleVersions: [
          ScheduleVersion(
            effectiveFrom: '2027-01-01',
            kind: ScheduleKind.specificDates,
            specificDates: ['2027-01-05', '2027-01-12'],
          ),
        ],
      );

      expect(ScheduleEngine.isScheduledOn(specificHabit, '2027-01-05'), isTrue);
      expect(ScheduleEngine.isScheduledOn(specificHabit, '2027-01-06'), isFalse);

      final editedLog = HabitLog(
        id: 'spec_20270105',
        habitId: 'spec',
        dateKey: '2027-01-05',
        value: 1,
        targetSnapshot: 1,
        updatedAt: DateTime(2027, 1, 7, 10, 0).millisecondsSinceEpoch,
      );
      expect(editedLog.isBackdatedOrEdited(rolloverHour: 4), isTrue);

      final sameDayLog = HabitLog(
        id: 'spec_20270105',
        habitId: 'spec',
        dateKey: '2027-01-05',
        value: 1,
        targetSnapshot: 1,
        updatedAt: DateTime(2027, 1, 5, 18, 0).millisecondsSinceEpoch,
      );
      expect(sameDayLog.isBackdatedOrEdited(rolloverHour: 4), isFalse);
    });
  });
}
