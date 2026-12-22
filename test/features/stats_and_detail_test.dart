import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/core/utils/date_keys.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/db/database_provider.dart';
import 'package:habit_tracker/data/repositories/habit_repository.dart';
import 'package:habit_tracker/data/repositories/log_repository.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:habit_tracker/features/habit_detail/habit_detail_screen.dart';
import 'package:habit_tracker/features/habit_detail/widgets/habit_month_calendar.dart';
import 'package:habit_tracker/features/stats/stats_screen.dart';
import 'package:habit_tracker/shared/widgets/heatmap.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('HabitDetailScreen renders KPIs, heatmap, calendar, and history',
      (tester) async {
    final db = AppDatabase.inMemory();
    final todayKey = DateKeys.todayKey(DateTime.now(), 4);
    final yesterdayKey = DateKeys.addDays(todayKey, -1);

    final habit = Habit(
      id: 'h-detail',
      name: 'Read 20 Pages',
      iconKey: 'book',
      colorValue: 0xFF4F46E5,
      startDate: yesterdayKey,
    );
    await HabitRepository(db).upsertHabit(habit);
    await LogRepository(db).upsertLog(
      habit: habit,
      dateKey: yesterdayKey,
      value: 1,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(
          home: HabitDetailScreen(habitId: 'h-detail'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Read 20 Pages'), findsOneWidget);
    expect(find.byType(ContributionHeatmap), findsOneWidget);
    expect(find.byType(HabitMonthCalendar), findsOneWidget);
    expect(find.text('Current Streak'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });

  testWidgets('StatsScreen renders heatmap, leaderboard, and saves weekly review',
      (tester) async {
    final db = AppDatabase.inMemory();
    final todayKey = DateKeys.todayKey(DateTime.now(), 4);
    final habit = Habit(
      id: 'h-stats',
      name: 'Quant PYQs',
      iconKey: 'study',
      colorValue: 0xFF10B981,
      startDate: todayKey,
    );
    await HabitRepository(db).upsertHabit(habit);
    await LogRepository(db).upsertLog(habit: habit, dateKey: todayKey, value: 1);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(home: StatsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Stats & Insights'), findsOneWidget);
    expect(find.text('Global Heatmap'), findsOneWidget);
    expect(find.text('Quant PYQs'), findsOneWidget);
    expect(find.text('Add Note'), findsOneWidget);

    await tester.ensureVisible(find.text('Add Note'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Note'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Wins'),
      'Finished Algebra',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Wins: Finished Algebra'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });
}
