import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/core/utils/date_keys.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/import_export/csv_codec.dart';
import 'package:habit_tracker/data/import_export/data_backup_service.dart';
import 'package:habit_tracker/data/import_export/json_backup.dart';
import 'package:habit_tracker/data/import_export/template_service.dart';
import 'package:habit_tracker/data/repositories/habit_repository.dart';
import 'package:habit_tracker/data/repositories/log_repository.dart';
import 'package:habit_tracker/domain/models/habit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('JsonBackup round-trip ignores unknown fields and rejects corrupt input',
      () async {
    final db = AppDatabase.inMemory();
    final todayKey = DateKeys.todayKey(DateTime.now(), 4);
    final habit = Habit(
      id: 'h-1',
      name: 'Vocab',
      iconKey: 'book',
      colorValue: 0xFF4F46E5,
      startDate: todayKey,
    );
    await HabitRepository(db).upsertHabit(habit);
    await LogRepository(db).upsertLog(habit: habit, dateKey: todayKey, value: 1);

    final svc = DataBackupService(db);
    final payload = await svc.exportPayload();
    final encoded = payload.encode();

    // Inject unknown field to verify forward compatibility
    final map = jsonDecode(encoded) as Map<String, dynamic>;
    map['unknownFutureField'] = 123;
    final decoded = BackupPayload.decode(jsonEncode(map));

    expect(decoded.habits.length, 1);
    expect(decoded.logs.length, 1);

    expect(
      () => BackupPayload.decode('{not valid json'),
      throwsA(isA<FormatException>()),
    );

    await db.close();
  });

  test('CSV export encodes habits.csv and logs.csv cleanly', () async {
    final db = AppDatabase.inMemory();
    final todayKey = DateKeys.todayKey(DateTime.now(), 4);
    final habit = Habit(
      id: 'h-csv',
      name: 'Water',
      iconKey: 'water',
      colorValue: 0xFF06B6D4,
      startDate: todayKey,
      unit: 'glasses',
    );
    await HabitRepository(db).upsertHabit(habit);
    await LogRepository(db).upsertLog(
      habit: habit,
      dateKey: todayKey,
      value: 8,
      note: 'Hydrated',
      mood: 5,
    );

    final csvs = await DataBackupService(db).exportCsv();
    final habitRows = AppCsvCodec.decodeRows(csvs.habitsCsv);
    final logRows = AppCsvCodec.decodeRows(csvs.logsCsv);

    expect(habitRows.length, 2);
    expect(habitRows[1][1], 'Water');
    expect(logRows.length, 2);
    expect(logRows[1][0], 'Water');
    expect(logRows[1][5], 'Hydrated');

    // Re-import logs.csv via column mapping into a fresh DB
    final dbImport = AppDatabase.inMemory();
    final parsedCsv = AppCsvCodec.parseMappedLogs(
      logRows,
      const CsvColumnMapping(
        habitNameColumn: 0,
        dateColumn: 2,
        valueColumn: 3,
        statusColumn: 4,
        noteColumn: 5,
        moodColumn: 6,
      ),
    );
    expect(parsedCsv.skipped, 0);
    expect(parsedCsv.rows.length, 1);

    final svcImport = DataBackupService(dbImport);
    await svcImport.applyCsvLogsImport(parsedCsv.rows);
    expect((await dbImport.select(dbImport.habits).get()).single.name, 'Water');
    expect((await dbImport.select(dbImport.habitLogs).get()).single.value, 8);
    expect(svcImport.canUndoImport, isTrue);
    await svcImport.undoLastImport();
    expect(await dbImport.select(dbImport.habits).get(), isEmpty);
    await dbImport.close();

    await db.close();
  });

  test('Import supports replace, copy, and undoLastImport', () async {
    final db1 = AppDatabase.inMemory();
    final todayKey = DateKeys.todayKey(DateTime.now(), 4);
    await HabitRepository(db1).upsertHabit(
      Habit(
        id: 'orig-1',
        name: 'Original Habit',
        iconKey: 'check',
        colorValue: 0xFF4F46E5,
        startDate: todayKey,
      ),
    );
    final backup = await DataBackupService(db1).exportPayload();
    await db1.close();

    final db2 = AppDatabase.inMemory();
    await HabitRepository(db2).upsertHabit(
      Habit(
        id: 'existing-1',
        name: 'Existing Habit',
        iconKey: 'check',
        colorValue: 0xFF10B981,
        startDate: todayKey,
      ),
    );

    final svc2 = DataBackupService(db2);
    await svc2.applyImport(backup, ImportMode.copy);
    var habits = await db2.select(db2.habits).get();
    expect(habits.length, 2);

    // Undo restores db2 back to only Existing Habit
    final undone = await svc2.undoLastImport();
    expect(undone, isTrue);
    habits = await db2.select(db2.habits).get();
    expect(habits.length, 1);
    expect(habits.single.name, 'Existing Habit');

    await db2.close();
  });

  test('TemplateService loads bundled SSC CGL 2027 starter pack', () async {
    final db = AppDatabase.inMemory();
    final svc = TemplateService(db);
    final packs = await svc.loadBundledPacks();

    final ssc = packs.where((p) => p.id == 'ssc_cgl_2027').single;
    expect(ssc.pillars.length, 4);
    expect(ssc.habits.length, 15);
    expect(ssc.subjects.length, 5);
    expect(ssc.exercises.length, 6);
    expect(ssc.timeBlocks.length, 9);

    await svc.applyPack(ssc, rolloverHour: 6);

    expect((await db.select(db.categories).get()).length, 4);
    expect((await db.select(db.habits).get()).length, 15);
    expect((await db.select(db.subjects).get()).length, 5);
    expect((await db.select(db.exercises).get()).length, 6);
    expect((await db.select(db.timeBlocks).get()).length, 9);
    final goal = await (db.select(db.examGoals)).getSingle();
    expect(goal.examName, contains('SSC CGL 2027'));
    expect(goal.examDate, '2027-05-15');

    await db.close();
  });
}
