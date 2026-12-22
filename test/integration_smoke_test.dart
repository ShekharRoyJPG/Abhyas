import 'dart:io';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/app.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/db/database_provider.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Integration smoke test: add habit, check in, restart, persists',
      (tester) async {
    final tempDir = Directory.systemTemp.createTempSync('habit_smoke_');
    final dbFile = File('${tempDir.path}/smoke.sqlite');
    addTearDown(() {
      if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
    });

    await tester.binding.setSurfaceSize(const Size(1000, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    // Session 1: Create a habit and check it in.
    final db1 = AppDatabase(NativeDatabase(dbFile));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db1)],
        child: const HabitTrackerApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('New Habit'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Habit name'),
      'Smoke Habit',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.circle_outlined));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Today (1/1)'), findsOneWidget);

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db1.close();

    // Session 2 ("Restart"): Re-open the same SQLite file and verify state.
    final db2 = AppDatabase(NativeDatabase(dbFile));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db2)],
        child: const HabitTrackerApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Smoke Habit'), findsOneWidget);
    expect(find.text('Today (1/1)'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db2.close();
  });
}
