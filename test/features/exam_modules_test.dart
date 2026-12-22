import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/db/database_provider.dart';
import 'package:habit_tracker/data/repositories/planner_repository.dart';
import 'package:habit_tracker/data/repositories/study_repository.dart';
import 'package:habit_tracker/data/repositories/workout_repository.dart';
import 'package:habit_tracker/features/modules/planner_and_exam_screen.dart';
import 'package:habit_tracker/features/modules/study_module_screen.dart';
import 'package:habit_tracker/features/modules/workout_module_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('StudyModuleScreen logs midnight-safe session and displays 4.0h',
      (tester) async {
    final db = AppDatabase.inMemory();
    await StudyRepository(db).upsertSubject(
      id: 'sub-1',
      name: 'Quant',
      colorValue: 0xFF3B82F6,
      annualHourGoal: 900,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(home: StudyModuleScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Quant'), findsOneWidget);

    await tester.tap(find.text('Log Session'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Total Study: 4.0h'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });

  testWidgets('WorkoutModuleScreen computes Epley 1RM (87.5 kg) from logged set',
      (tester) async {
    final db = AppDatabase.inMemory();
    await WorkoutRepository(db).upsertExercise(
      id: 'ex-1',
      name: 'Bench Press',
      startKg: 75,
      goal1Rm: 105,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(home: WorkoutModuleScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log Workout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Est 1RM: 87.5 kg / 105 kg'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });

  testWidgets('PlannerAndExamScreen renders exam goal and midnight time block',
      (tester) async {
    final db = AppDatabase.inMemory();
    final planner = PlannerRepository(db);
    await planner.upsertExamGoal(
      id: 'g1',
      examName: 'SSC CGL 2027',
      examDate: '2027-05-15',
    );
    await planner.upsertTimeBlock(
      id: 'tb1',
      startMinutes: 23 * 60 + 45,
      endMinutes: 1 * 60 + 30,
      title: 'Night block 2',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(home: PlannerAndExamScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('SSC CGL 2027'), findsOneWidget);
    expect(find.text('Night block 2'), findsOneWidget);
    expect(find.text('23:45 – 01:30 (+1d)'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });
}
