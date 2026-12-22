import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/app.dart';
import 'package:habit_tracker/core/utils/date_keys.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/db/database_provider.dart';
import 'package:habit_tracker/data/repositories/habit_repository.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Create habit via editor, check in on Today, and undo',
      (tester) async {
    final db = AppDatabase.inMemory();

    await tester.binding.setSurfaceSize(const Size(1000, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const HabitTrackerApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No habits scheduled for this day'), findsOneWidget);

    // Open Habit Editor via FAB
    await tester.tap(find.text('New Habit'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Habit name'),
      'Morning Vocab',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Morning Vocab'), findsOneWidget);
    expect(find.text('Today (0/1)'), findsOneWidget);

    // Tap checkbox check-in
    await tester.tap(find.byIcon(Icons.circle_outlined));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Today (1/1)'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Today (0/1)'), findsOneWidget);

    // Expire SnackBar timer and unmount ProviderScope before closing DB.
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });

  testWidgets('Count, rating, and choice tracking modes update logs reactively',
      (tester) async {
    final db = AppDatabase.inMemory();

    final todayKey = DateKeys.todayKey(DateTime.now(), 4);
    final repo = HabitRepository(db);

    await repo.upsertHabit(
      Habit(
        id: 'count-1',
        name: 'PYQs',
        iconKey: 'book',
        colorValue: 0xFF3B82F6,
        trackingMode: TrackingMode.count,
        targetValue: 50,
        quickIncrements: const [10],
        startDate: todayKey,
        sortOrder: 1,
      ),
    );
    await repo.upsertHabit(
      Habit(
        id: 'choice-1',
        name: 'Workout Split',
        iconKey: 'gym',
        colorValue: 0xFF10B981,
        trackingMode: TrackingMode.choice,
        choiceOptions: const [
          ChoiceOptionDef(key: 'push', label: 'Push'),
          ChoiceOptionDef(key: 'pull', label: 'Pull'),
        ],
        startDate: todayKey,
        sortOrder: 2,
      ),
    );

    await tester.binding.setSurfaceSize(const Size(1000, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const HabitTrackerApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('0/50'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add_circle));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('10/50'), findsOneWidget);

    await tester.tap(find.text('Push'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Today (1/2)'), findsOneWidget);

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });
}
