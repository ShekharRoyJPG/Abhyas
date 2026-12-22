import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/domain/engine/scoring_engine.dart';
import 'package:habit_tracker/domain/engine/session_math.dart';
import 'package:habit_tracker/domain/engine/stats_engine.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/domain/models/habit.dart';

void main() {
  group('StatsEngine', () {
    test('excludes neutral days from completion rate and computes pacing', () {
      const habit = Habit(
        id: 'h1',
        name: 'Read',
        iconKey: 'book',
        colorValue: 0xFF4F46E5,
        startDate: '2027-01-01',
      );
      final logs = [
        const HabitLog(
          id: '1',
          habitId: 'h1',
          dateKey: '2027-01-01',
          value: 1,
          targetSnapshot: 1,
        ),
        const HabitLog(
          id: '2',
          habitId: 'h1',
          dateKey: '2027-01-02',
          status: LogStatus.skipped,
          targetSnapshot: 1,
        ),
        // 2027-01-03 missed
      ];

      final stats = StatsEngine.computeForHabit(
        habit: habit,
        logs: logs,
        todayKey: '2027-01-04',
      );

      // Scheduled (non-neutral) = Jan 1 (done) + Jan 3 (missed) = 2
      expect(stats.scheduledCount, 2);
      expect(stats.completedCount, 1);
      expect(stats.completionRate, closeTo(0.5, 0.001));

      final pacing = StatsEngine.computePacing(
        achieved: 40,
        goal: 100,
        elapsedDays: 10,
        totalDays: 20,
      );
      expect(pacing.periodElapsedShare, closeTo(0.5, 0.001));
      expect(pacing.goalAchievedShare, closeTo(0.4, 0.001));
      expect(pacing.requiredDailyRate, closeTo(6.0, 0.001));
      expect(pacing.projectedTotal, closeTo(80.0, 0.001));
    });
  });

  group('ScoringEngine', () {
    test('computes weighted strict vs partial-credit daily execution score', () {
      final categories = {
        'c1': const Category(
          id: 'c1',
          name: 'SSC Core',
          colorValue: 0xFF4F46E5,
          iconKey: 'book',
          weight: 2.0,
        ),
        'c2': const Category(
          id: 'c2',
          name: 'Gym',
          colorValue: 0xFF10B981,
          iconKey: 'gym',
          weight: 1.0,
        ),
      };
      final habits = [
        const Habit(
          id: 'h1',
          name: 'Vocab',
          iconKey: 'book',
          colorValue: 0xFF4F46E5,
          categoryId: 'c1',
          startDate: '2027-01-01',
        ),
        const Habit(
          id: 'h2',
          name: 'Water',
          iconKey: 'drop',
          colorValue: 0xFF10B981,
          categoryId: 'c2',
          trackingMode: TrackingMode.count,
          targetValue: 10,
          startDate: '2027-01-01',
        ),
      ];
      final logs = {
        'h1': const HabitLog(
          id: 'l1',
          habitId: 'h1',
          dateKey: '2027-01-01',
          value: 1,
          targetSnapshot: 1,
        ),
        'h2': const HabitLog(
          id: 'l2',
          habitId: 'h2',
          dateKey: '2027-01-01',
          value: 5,
          targetSnapshot: 10,
        ),
      };

      final strict = ScoringEngine.dailyExecutionScore(
        habits: habits,
        categoriesById: categories,
        logsByHabitId: logs,
        dateKey: '2027-01-01',
        todayKey: '2027-01-01',
        partialCredit: false,
      );
      expect(strict, closeTo(2.0 / 3.0, 0.001));

      final partial = ScoringEngine.dailyExecutionScore(
        habits: habits,
        categoriesById: categories,
        logsByHabitId: logs,
        dateKey: '2027-01-01',
        todayKey: '2027-01-01',
        partialCredit: true,
      );
      expect(partial, closeTo(2.5 / 3.0, 0.001));
    });
  });

  group('SessionMath & Epley 1RM', () {
    test('21:30 -> 01:45 with 15-min break gives 4.0 net hours', () {
      final w = SessionMath.resolveMidnightSafeWindow(
        anchorDateKey: '2027-01-10',
        startHhMm: '21:30',
        endHhMm: '01:45',
        rolloverHour: 6,
      );
      final netSeconds = SessionMath.computeNetSeconds(
        startAt: w.startAt,
        endAt: w.endAt,
        breakMinutes: 15,
      );

      expect(w.logicalDateKey, '2027-01-10');
      expect(netSeconds, 4 * 3600);
    });

    test('sleep session starting at 02:00 belongs to logical day in progress', () {
      final w = SessionMath.resolveMidnightSafeWindow(
        anchorDateKey: '2027-01-10',
        startHhMm: '02:00',
        endHhMm: '09:00',
        rolloverHour: 6,
      );
      expect(w.logicalDateKey, '2027-01-10');
      expect(
        SessionMath.computeNetSeconds(startAt: w.startAt, endAt: w.endAt),
        7 * 3600,
      );
    });

    test('rejects time input without a colon', () {
      expect(
        () => SessionMath.parseTimeOfDay('2130'),
        throwsA(isA<FormatException>()),
      );
    });

    test('computes Epley 1RM matching workbook (75 kg x 5 = 87.5)', () {
      expect(SessionMath.epley1Rm(weightKg: 75, reps: 5), closeTo(87.5, 0.001));
      expect(SessionMath.epley1Rm(weightKg: 100, reps: 1), closeTo(100, 0.001));
    });
  });
}
