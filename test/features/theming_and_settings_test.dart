import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/app.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/db/database_provider.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/shared/theme/app_theme.dart';
import 'package:habit_tracker/shared/theme/theme_extensions.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('AppTheme builds pure-black AMOLED theme and checks WCAG AA contrast',
      () {
    final amoled = AppTheme.build(
      brightness: Brightness.dark,
      isAmoled: true,
      cardStyle: CardStyle.compact,
      cornerRadius: 8,
    );
    expect(amoled.scaffoldBackgroundColor, const Color(0xFF000000));
    expect(amoled.cardTheme.color, const Color(0xFF0A0A0A));
    expect(amoled.cardTheme.elevation, 0);

    final ext = amoled.extension<HabitThemeExtension>()!;
    expect(ext.cardStyle, CardStyle.compact);
    expect(ext.cornerRadius, 8);
    expect(ext.isAmoled, isTrue);

    // White on light yellow fails WCAG AA (< 4.5)
    expect(AppTheme.failsWcagAa(const Color(0xFFFFFF99), Colors.white), isTrue);
    // Black on white passes WCAG AA
    expect(AppTheme.failsWcagAa(Colors.white, Colors.black), isFalse);
  });

  testWidgets('Appearance & Streak settings update theme and DB live',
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

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Appearance'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('AMOLED'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Compact'));
    await tester.pumpAndSettle();

    final row = await (db.select(db.appSettingsTable)
          ..where((t) => t.id.equals('app')))
        .getSingle();
    expect(row.themeMode, AppThemeMode.amoled);
    expect(row.cardStyle, CardStyle.compact);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });
}
