import 'dart:typed_data';
import 'package:uuid/uuid.dart';

import '../../domain/engine/session_math.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/habit.dart';
import '../../domain/models/study_and_fitness.dart';
import '../db/database.dart';
import '../repositories/habit_repository.dart';
import '../repositories/log_repository.dart';
import '../repositories/mappers.dart';
import '../repositories/study_repository.dart';
import '../repositories/test_repository.dart';
import '../repositories/workout_repository.dart';
import 'data_backup_service.dart';
import 'json_backup.dart';
import 'workbook_codec.dart';

class WorkbookService {
  WorkbookService(this._db, this._backupService);

  final AppDatabase _db;
  final DataBackupService _backupService;

  Future<Uint8List> exportWorkbook() async {
    final habits =
        (await _db.select(_db.habits).get()).map(DbMappers.habitFromRow).toList();
    final logs = (await _db.select(_db.habitLogs).get())
        .map(DbMappers.logFromRow)
        .toList();
    final testRows = await _db.select(_db.testAttempts).get();
    final mocks = [
      for (final t in testRows)
        TestAttempt(
          id: t.id,
          dateKey: t.dateKey,
          platformName: t.platformName,
          examTier: t.examTier,
          total: t.total,
          maxScore: t.maxScore,
          scorePercent: t.scorePercent,
          accuracyPercent: t.accuracyPercent,
          percentile: t.percentile,
          topLeak: t.topLeak,
        ),
    ];
    final workoutRows = await _db.select(_db.workoutSessions).get();
    final workouts = [
      for (final w in workoutRows)
        (
          dateKey: w.dateKey,
          splitKey: w.splitKey,
          durationMinutes: w.durationMinutes,
          energy: w.energy,
          notes: w.notes,
        ),
    ];
    final sessionRows = await _db.select(_db.timeSessions).get();
    final nightSessions = [
      for (final s in sessionRows)
        if (s.blockTag == SessionBlockTag.night)
          TimeSession(
            id: s.id,
            habitId: s.habitId,
            dateKey: s.dateKey,
            startAt: DateTime.fromMillisecondsSinceEpoch(s.startAt).toLocal(),
            endAt: DateTime.fromMillisecondsSinceEpoch(s.endAt).toLocal(),
            breakMinutes: s.breakMinutes,
            netSeconds: s.netSeconds,
            subjectId: s.subjectId,
            blockTag: s.blockTag,
            dnd: s.dnd,
            pomodoros: s.pomodoros,
            note: s.note,
          ),
    ];
    final goal = await (_db.select(_db.examGoals)..limit(1)).getSingleOrNull();

    return WorkbookCodec.encode(
      habits: habits,
      logs: logs,
      mocks: mocks,
      workouts: workouts,
      nightSessions: nightSessions,
      examName: goal?.examName ?? 'SSC CGL 2027',
      examDate: goal?.examDate ?? '2027-05-15',
    );
  }

  /// Imports parsed `.xlsx` data after writing a pre-import safety backup.
  Future<void> applyWorkbookImport(
    ParsedWorkbookData data, {
    int rolloverHour = 6,
  }) async {
    // Write safety backup first (Section 11 & 17.9)
    final current = await _backupService.exportPayload();
    await _backupService.applyImport(current, ImportMode.merge);

    const uuid = Uuid();
    final habitRepo = HabitRepository(_db);
    final logRepo = LogRepository(_db);
    final testRepo = TestRepository(_db);
    final workoutRepo = WorkoutRepository(_db);
    final studyRepo = StudyRepository(_db);

    final existingHabits =
        (await _db.select(_db.habits).get()).map(DbMappers.habitFromRow).toList();
    final byName = {for (final h in existingHabits) h.name.toLowerCase(): h};

    for (final entry in data.habitLogs) {
      var habit = byName[entry.habitName.toLowerCase()];
      if (habit == null) {
        habit = Habit(
          id: uuid.v4(),
          name: entry.habitName,
          iconKey: 'check',
          colorValue: 0xFF4F46E5,
          startDate: entry.dateKey,
        );
        await habitRepo.upsertHabit(habit);
        byName[entry.habitName.toLowerCase()] = habit;
      }
      await logRepo.upsertLog(
        habit: habit,
        dateKey: entry.dateKey,
        value: entry.value,
      );
    }

    for (final m in data.testAttempts) {
      await testRepo.upsertTestAttempt(m);
    }

    for (final w in data.workouts) {
      await workoutRepo.logWorkoutWithSets(
        sessionId: uuid.v4(),
        dateKey: w.dateKey,
        splitKey: w.splitKey,
        durationMinutes: w.durationMinutes,
        energy: w.energy,
        notes: w.notes,
        sets: const [],
      );
    }

    for (final s in data.nightSessions) {
      final win = SessionMath.resolveMidnightSafeWindow(
        anchorDateKey: s.dateKey,
        startHhMm: s.startHhMm,
        endHhMm: s.endHhMm,
        rolloverHour: rolloverHour,
      );
      final netSec = SessionMath.computeNetSeconds(
        startAt: win.startAt,
        endAt: win.endAt,
        breakMinutes: s.breakMinutes,
      );
      await studyRepo.logTimeSession(
        id: uuid.v4(),
        dateKey: win.logicalDateKey,
        startAt: win.startAt,
        endAt: win.endAt,
        breakMinutes: s.breakMinutes,
        netSeconds: netSec,
        blockTag: SessionBlockTag.night,
        dnd: s.dnd,
        pomodoros: s.pomodoros,
        note: s.note,
      );
    }
  }
}
