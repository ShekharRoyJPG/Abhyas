import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/core/utils/date_keys.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/db/database_provider.dart';
import 'package:habit_tracker/data/repositories/category_repository.dart';
import 'package:habit_tracker/data/repositories/habit_repository.dart';
import 'package:habit_tracker/data/repositories/planner_repository.dart';
import 'package:habit_tracker/data/repositories/study_repository.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:habit_tracker/features/stats/dashboard_view.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('DashboardView renders KPIs, scorecard, pillar table, and customizes',
      (tester) async {
    final db = AppDatabase.inMemory();
    final todayKey = DateKeys.todayKey(DateTime.now(), 4);

    await CategoryRepository(db).upsertCategory(
      const Category(
        id: 'cat-ssc',
        name: 'SSC Core',
        colorValue: 0xFF4F46E5,
        iconKey: 'book',
      ),
    );
    await HabitRepository(db).upsertHabit(
      Habit(
        id: 'h1',
        name: 'Quant PYQs',
        iconKey: 'book',
        colorValue: 0xFF4F46E5,
        categoryId: 'cat-ssc',
        monthlyGoalDays: 28,
        startDate: todayKey,
      ),
    );
    await StudyRepository(db).upsertSubject(
      id: 'sub-1',
      name: 'Quant',
      colorValue: 0xFF3B82F6,
      annualHourGoal: 900,
    );
    await PlannerRepository(db).upsertExamGoal(
      id: 'g1',
      examName: 'SSC CGL 2027',
      examDate: '2027-05-15',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(
          home: Scaffold(body: DashboardView()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Executive Dashboard'), findsOneWidget);
    expect(find.text('SSC CGL 2027'), findsOneWidget);
    expect(find.text('Monthly Executive Scorecard (${DateKeys.parse(todayKey).year})'),
        findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Annual Pillar Table (${DateKeys.parse(todayKey).year})'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Annual Pillar Table (${DateKeys.parse(todayKey).year})'),
        findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Subject Pacing & Projections'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Subject Pacing & Projections'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Customize'),
      -300,
      scrollable: find.byType(Scrollable).first,
    );

    // Customize: toggle off Mock Average %
    await tester.tap(find.text('Customize'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mock Average %'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Mock Avg'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });
}
