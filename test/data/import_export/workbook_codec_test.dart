import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/import_export/data_backup_service.dart';
import 'package:habit_tracker/data/import_export/workbook_codec.dart';
import 'package:habit_tracker/data/import_export/workbook_service.dart';
import 'package:habit_tracker/data/repositories/habit_repository.dart';
import 'package:habit_tracker/data/repositories/log_repository.dart';
import 'package:habit_tracker/data/repositories/study_repository.dart';
import 'package:habit_tracker/data/repositories/test_repository.dart';
import 'package:habit_tracker/data/repositories/workout_repository.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/domain/models/habit.dart';
import 'package:habit_tracker/domain/models/study_and_fitness.dart';

void main() {
  test('WorkbookService exports 6-sheet .xlsx and imports it cleanly',
      () async {
    final db1 = AppDatabase.inMemory();
    const habit = Habit(
      id: 'h-wb',
      name: 'Vocab',
      iconKey: 'book',
      colorValue: 0xFF4F46E5,
      startDate: '2027-01-01',
    );
    await HabitRepository(db1).upsertHabit(habit);
    await LogRepository(db1)
        .upsertLog(habit: habit, dateKey: '2027-01-01', value: 1);
    await TestRepository(db1).upsertTestAttempt(
      const TestAttempt(
        id: 'm1',
        dateKey: '2027-01-02',
        platformName: 'Testbook',
        examTier: 'Tier-1',
        total: 150,
        maxScore: 200,
        scorePercent: 75,
        accuracyPercent: 88,
        topLeak: 'Geometry speed',
      ),
    );
    await WorkoutRepository(db1).logWorkoutWithSets(
      sessionId: 'w1',
      dateKey: '2027-01-02',
      splitKey: 'Push',
      durationMinutes: 75,
      energy: 5,
      sets: const [],
    );
    await StudyRepository(db1).logTimeSession(
      id: 's1',
      dateKey: '2027-01-02',
      startAt: DateTime(2027, 1, 2, 21, 30),
      endAt: DateTime(2027, 1, 3, 1, 45),
      breakMinutes: 15,
      netSeconds: 4 * 3600,
      blockTag: SessionBlockTag.night,
      dnd: true,
      pomodoros: 4,
    );

    final wb1 = WorkbookService(db1, DataBackupService(db1));
    final bytes = await wb1.exportWorkbook();
    await db1.close();

    final parsed = WorkbookCodec.decode(bytes);
    expect(parsed.habitLogs.length, 1);
    expect(parsed.testAttempts.length, 1);
    expect(parsed.workouts.length, 1);
    expect(parsed.nightSessions.length, 1);
    expect(parsed.skippedRows, 0);

    final db2 = AppDatabase.inMemory();
    final backup2 = DataBackupService(db2);
    final wb2 = WorkbookService(db2, backup2);
    await wb2.applyWorkbookImport(parsed, rolloverHour: 6);

    expect((await db2.select(db2.habits).get()).length, 1);
    expect((await db2.select(db2.habitLogs).get()).length, 1);
    expect((await db2.select(db2.testAttempts).get()).length, 1);
    expect((await db2.select(db2.workoutSessions).get()).length, 1);
    expect((await db2.select(db2.timeSessions).get()).single.netSeconds, 4 * 3600);
    expect(backup2.canUndoImport, isTrue);

    await db2.close();
  });
}
