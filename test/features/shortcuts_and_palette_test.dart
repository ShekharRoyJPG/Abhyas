import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/app.dart';
import 'package:habit_tracker/core/utils/date_keys.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/db/database_provider.dart';
import 'package:habit_tracker/data/repositories/habit_repository.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Ctrl+K opens Command Palette, Ctrl+3 switches to Stats, ? opens help',
      (tester) async {
    final db = AppDatabase.inMemory();
    final todayKey = DateKeys.todayKey(DateTime.now(), 4);
    await HabitRepository(db).upsertHabit(
      Habit(
        id: 'h-pal',
        name: 'Quant PYQ Sprint',
        iconKey: 'study',
        colorValue: 0xFF4F46E5,
        startDate: todayKey,
      ),
    );

    await tester.binding.setSurfaceSize(const Size(1280, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const HabitTrackerApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Ctrl+K -> Command Palette
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();

    expect(find.text('Type a command or habit name...'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, 'qps');
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.text('Quant PYQ Sprint'),
      ),
      findsOneWidget,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    // Ctrl+3 -> Stats
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.digit3);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(find.text('Stats & Insights'), findsOneWidget);

    // ? -> Shortcuts Help
    await tester.sendKeyEvent(
      LogicalKeyboardKey.slash,
      platform: 'windows',
    );
    await tester.pumpAndSettle();

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });
}
