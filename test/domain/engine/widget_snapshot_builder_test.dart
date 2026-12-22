import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/domain/engine/widget_snapshot_builder.dart';
import 'package:habit_tracker/domain/models/app_settings.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:habit_tracker/domain/models/streak_rule.dart';

void main() {
  test('WidgetSnapshotBuilder produces all 10 widget sections accurately', () {
    final now = DateTime(2027, 1, 10, 9, 0);
    const h1 = Habit(
      id: 'h1',
      name: 'Quant PYQs',
      iconKey: 'book',
      colorValue: 0xFF5EEAD4,
      trackingMode: TrackingMode.count,
      targetValue: 50,
      startDate: '2027-01-01',
      reminders: [
        ReminderConfig(id: 'r1', minutesSinceMidnight: 11 * 60),
      ],
    );
    const h2 = Habit(
      id: 'h2',
      name: 'Focus Timer',
      iconKey: 'timer',
      colorValue: 0xFFFBBF24,
      trackingMode: TrackingMode.timer,
      targetValue: 1500,
      startDate: '2027-01-01',
    );

    final snap = WidgetSnapshotBuilder.build(
      now: now,
      settings: const AppSettings(),
      habits: const [h1, h2],
      categoriesById: const {},
      allLogs: const [
        HabitLog(
          id: 'h1_20270110',
          habitId: 'h1',
          dateKey: '2027-01-10',
          value: 50,
          targetSnapshot: 50,
        ),
      ],
      config: const WidgetConfig(
        oneTapHabitId: 'h1',
        timerHabitId: 'h2',
        goalTitle: 'SSC CGL',
        goalDateKey: '2027-05-15',
      ),
    );

    expect(snap['doneCount'], 1);
    expect(snap['totalCount'], 2);
    expect((snap['todayItems'] as List).length, 1);
    expect((snap['streakWeek'] as Map)['dots'], hasLength(7));
    expect((snap['heatmap'] as Map)['cells'], hasLength(98));
    expect((snap['weeklyBars'] as Map)['values'], hasLength(7));
    expect((snap['oneTap'] as Map)['isDone'], isTrue);
    expect((snap['timer'] as Map)['name'], 'Focus Timer');
    expect((snap['nextReminder'] as Map)['time'], '11:00');
    expect((snap['goalCountdown'] as Map)['daysLeft'], 125);
  });
}
