import 'dart:io';
import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/enums.dart';
import '../../domain/models/habit.dart';
import '../db/database.dart';
import '../repositories/habit_repository.dart';
import '../repositories/log_repository.dart';
import '../repositories/mappers.dart';
import 'csv_codec.dart';
import 'json_backup.dart';

class ImportPreview {
  const ImportPreview({
    required this.payload,
    required this.habitsCount,
    required this.logsCount,
    required this.categoriesCount,
    required this.conflictsCount,
  });

  final BackupPayload payload;
  final int habitsCount;
  final int logsCount;
  final int categoriesCount;
  final int conflictsCount;
}

class DataBackupService {
  DataBackupService(this._db);

  final AppDatabase _db;
  BackupPayload? _lastSafetyBackup;

  bool get canUndoImport => _lastSafetyBackup != null;

  Future<BackupPayload> exportPayload() async {
    final settingsRow = await (_db.select(_db.appSettingsTable)
          ..where((t) => t.id.equals('app')))
        .getSingleOrNull();
    final categories = await _db.select(_db.categories).get();
    final habits = await _db.select(_db.habits).get();
    final logs = await _db.select(_db.habitLogs).get();
    final subjects = await _db.select(_db.subjects).get();
    final chapters = await _db.select(_db.chapters).get();
    final sessions = await _db.select(_db.timeSessions).get();
    final tests = await _db.select(_db.testAttempts).get();
    final errors = await _db.select(_db.errorNotes).get();
    final exercises = await _db.select(_db.exercises).get();
    final workouts = await _db.select(_db.workoutSessions).get();
    final sets = await _db.select(_db.setEntries).get();
    final goals = await _db.select(_db.examGoals).get();
    final phases = await _db.select(_db.examPhases).get();
    final blocks = await _db.select(_db.timeBlocks).get();
    final reviews = await _db.select(_db.periodReviews).get();
    final templates = await _db.select(_db.habitTemplates).get();

    return BackupPayload(
      app: 'habit_tracker',
      schemaVersion: BackupPayload.currentSchemaVersion,
      exportedAt: DateTime.now().toUtc().toIso8601String(),
      settings: settingsRow?.toJson(),
      categories: [for (final r in categories) r.toJson()],
      habits: [for (final r in habits) r.toJson()],
      logs: [for (final r in logs) r.toJson()],
      subjects: [for (final r in subjects) r.toJson()],
      chapters: [for (final r in chapters) r.toJson()],
      timeSessions: [for (final r in sessions) r.toJson()],
      testAttempts: [for (final r in tests) r.toJson()],
      errorNotes: [for (final r in errors) r.toJson()],
      exercises: [for (final r in exercises) r.toJson()],
      workoutSessions: [for (final r in workouts) r.toJson()],
      setEntries: [for (final r in sets) r.toJson()],
      examGoals: [for (final r in goals) r.toJson()],
      examPhases: [for (final r in phases) r.toJson()],
      timeBlocks: [for (final r in blocks) r.toJson()],
      periodReviews: [for (final r in reviews) r.toJson()],
      habitTemplates: [for (final r in templates) r.toJson()],
    );
  }

  Future<({String habitsCsv, String logsCsv})> exportCsv() async {
    final payload = await exportPayload();
    final names = <String, String>{
      for (final h in payload.habits)
        (h['id'] as String): (h['name'] as String? ?? ''),
    };
    return (
      habitsCsv: AppCsvCodec.encodeHabits(payload.habits),
      logsCsv: AppCsvCodec.encodeLogs(logs: payload.logs, habitNamesById: names),
    );
  }

  Future<ImportPreview> previewImport(String rawJson) async {
    final payload = BackupPayload.decode(rawJson);
    final existingHabitIds =
        (await _db.select(_db.habits).get()).map((e) => e.id).toSet();
    final conflicts = payload.habits
        .where((h) => existingHabitIds.contains(h['id']))
        .length;

    return ImportPreview(
      payload: payload,
      habitsCount: payload.habits.length,
      logsCount: payload.logs.length,
      categoriesCount: payload.categories.length,
      conflictsCount: conflicts,
    );
  }

  /// Imports [payload] with an automatic pre-import safety backup (Section 11).
  Future<void> applyImport(BackupPayload payload, ImportMode mode) async {
    _lastSafetyBackup = await exportPayload();
    await _applyPayload(payload, mode);
  }

  Future<bool> undoLastImport() async {
    final safety = _lastSafetyBackup;
    if (safety == null) return false;
    await _applyPayload(safety, ImportMode.replace);
    _lastSafetyBackup = null;
    return true;
  }

  /// Imports mapped CSV log rows after writing a pre-import safety backup.
  Future<void> applyCsvLogsImport(List<ParsedCsvLogRow> rows) async {
    _lastSafetyBackup = await exportPayload();
    const uuid = Uuid();
    final habitRepo = HabitRepository(_db);
    final logRepo = LogRepository(_db);

    final existing =
        (await _db.select(_db.habits).get()).map(DbMappers.habitFromRow).toList();
    final byName = {for (final h in existing) h.name.toLowerCase(): h};

    for (final r in rows) {
      var habit = byName[r.habitName.toLowerCase()];
      if (habit == null) {
        habit = Habit(
          id: uuid.v4(),
          name: r.habitName,
          iconKey: 'check',
          colorValue: 0xFF4F46E5,
          startDate: r.dateKey,
        );
        await habitRepo.upsertHabit(habit);
        byName[r.habitName.toLowerCase()] = habit;
      }
      final status = LogStatus.values.firstWhere(
        (e) => e.name == r.status,
        orElse: () => LogStatus.normal,
      );
      await logRepo.upsertLog(
        habit: habit,
        dateKey: r.dateKey,
        value: r.value,
        status: status,
        note: r.note,
        mood: r.mood,
      );
    }
  }

  Future<void> resetAllLocalData() async {
    _lastSafetyBackup = await exportPayload();
    await _db.transaction(() async {
      await _clearAllTables();
      await _db.delete(_db.studyDoubts).go();
      await _db.delete(_db.priorityMockAlerts).go();
      await _db.delete(_db.timerStates).go();
      await _db.delete(_db.reminderHealthLogs).go();
      await _db.delete(_db.syncCursors).go();
    });
  }

  Future<void> _clearAllTables() async {
    await _db.delete(_db.setEntries).go();
    await _db.delete(_db.workoutSessions).go();
    await _db.delete(_db.exercises).go();
    await _db.delete(_db.errorNotes).go();
    await _db.delete(_db.testAttempts).go();
    await _db.delete(_db.timeSessions).go();
    await _db.delete(_db.chapters).go();
    await _db.delete(_db.subjects).go();
    await _db.delete(_db.examPhases).go();
    await _db.delete(_db.examGoals).go();
    await _db.delete(_db.timeBlocks).go();
    await _db.delete(_db.periodReviews).go();
    await _db.delete(_db.habitTemplates).go();
    await _db.delete(_db.habitLogs).go();
    await _db.delete(_db.habits).go();
    await _db.delete(_db.categories).go();
  }

  Future<void> _applyPayload(BackupPayload payload, ImportMode mode) async {
    final uuid = const Uuid();
    await _db.transaction(() async {
      if (mode == ImportMode.replace) {
        await _clearAllTables();
      }

      final catIdMap = <String, String>{};
      for (final raw in payload.categories) {
        final origId = raw['id'] as String;
        final id = mode == ImportMode.copy ? uuid.v4() : origId;
        catIdMap[origId] = id;
        final row = CategoryRow.fromJson({...raw, 'id': id, 'isDirty': true});
        await _upsertLww(_db.categories, row, row.id, row.updatedAt, mode);
      }

      final habitIdMap = <String, String>{};
      for (final raw in payload.habits) {
        final origId = raw['id'] as String;
        final id = mode == ImportMode.copy ? uuid.v4() : origId;
        habitIdMap[origId] = id;
        final origCat = raw['categoryId'] as String?;
        final row = HabitRow.fromJson({
          ...raw,
          'id': id,
          'categoryId': origCat != null ? (catIdMap[origCat] ?? origCat) : null,
          'isDirty': true,
        });
        await _upsertLww(_db.habits, row, row.id, row.updatedAt, mode);
      }

      for (final raw in payload.logs) {
        final origHabit = raw['habitId'] as String;
        final habitId = habitIdMap[origHabit] ?? origHabit;
        final dateKey = raw['dateKey'] as String;
        final id = mode == ImportMode.copy
            ? '${habitId}_${dateKey.replaceAll('-', '')}'
            : (raw['id'] as String);
        final row = HabitLogRow.fromJson({
          ...raw,
          'id': id,
          'habitId': habitId,
          'isDirty': true,
        });
        await _upsertLww(_db.habitLogs, row, row.id, row.updatedAt, mode);
      }

      final subjectIdMap = <String, String>{};
      for (final raw in payload.subjects) {
        final origId = raw['id'] as String;
        final id = mode == ImportMode.copy ? uuid.v4() : origId;
        subjectIdMap[origId] = id;
        final row = SubjectRow.fromJson({...raw, 'id': id, 'isDirty': true});
        await _upsertLww(_db.subjects, row, row.id, row.updatedAt, mode);
      }

      for (final raw in payload.chapters) {
        final origSub = raw['subjectId'] as String;
        final id = mode == ImportMode.copy ? uuid.v4() : (raw['id'] as String);
        final row = ChapterRow.fromJson({
          ...raw,
          'id': id,
          'subjectId': subjectIdMap[origSub] ?? origSub,
          'isDirty': true,
        });
        await _upsertLww(_db.chapters, row, row.id, row.updatedAt, mode);
      }

      for (final raw in payload.exercises) {
        final row = ExerciseRow.fromJson({...raw, 'isDirty': true});
        await _upsertLww(_db.exercises, row, row.id, row.updatedAt, mode);
      }

      for (final raw in payload.examGoals) {
        final row = ExamGoalRow.fromJson({...raw, 'isDirty': true});
        await _upsertLww(_db.examGoals, row, row.id, row.updatedAt, mode);
      }

      for (final raw in payload.timeBlocks) {
        final origHab = raw['linkedHabitId'] as String?;
        final row = TimeBlockRow.fromJson({
          ...raw,
          'linkedHabitId':
              origHab != null ? (habitIdMap[origHab] ?? origHab) : null,
          'isDirty': true,
        });
        await _upsertLww(_db.timeBlocks, row, row.id, row.updatedAt, mode);
      }
    });
  }

  Future<void> _upsertLww<T extends Table, D extends Insertable<D>>(
    TableInfo<T, D> table,
    D row,
    String id,
    int incomingUpdatedAt,
    ImportMode mode,
  ) async {
    if (mode != ImportMode.merge) {
      await _db.into(table).insertOnConflictUpdate(row);
      return;
    }
    final existing = await _db
        .customSelect(
          'SELECT updated_at FROM ${table.actualTableName} WHERE id = ?',
          variables: [Variable.withString(id)],
        )
        .getSingleOrNull();
    if (existing == null || incomingUpdatedAt >= existing.read<int>('updated_at')) {
      await _db.into(table).insertOnConflictUpdate(row);
    }
  }

  /// Writes a weekly JSON snapshot AND per-table CSV folder, keeping the last 5.
  Future<File> createAutoBackupSnapshot() async {
    final dir = await getApplicationSupportDirectory();
    final backupDir = Directory(p.join(dir.path, 'backups'));
    if (!backupDir.existsSync()) backupDir.createSync(recursive: true);

    final payload = await exportPayload();
    final stamp = DateTime.now().toUtc().millisecondsSinceEpoch;
    final file = File(p.join(backupDir.path, 'backup_$stamp.json'));
    await file.writeAsString(payload.encode());

    final csvDir = Directory(p.join(backupDir.path, 'csv_$stamp'));
    await exportAllTablesAsCsvDirectory(csvDir);

    final files = backupDir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.json'))
        .toList()
      ..sort((a, b) => b.path.compareTo(a.path));
    for (final old in files.skip(5)) {
      await old.delete();
    }

    final csvDirs = backupDir
        .listSync()
        .whereType<Directory>()
        .where((d) => p.basename(d.path).startsWith('csv_'))
        .toList()
      ..sort((a, b) => b.path.compareTo(a.path));
    for (final oldDir in csvDirs.skip(5)) {
      await oldDir.delete(recursive: true);
    }

    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (_db.update(_db.deviceStateTable)..where((t) => t.id.equals('local')))
        .write(DeviceStateTableCompanion(lastAutoBackupAt: Value(nowMs)));

    return file;
  }

  /// Runs a weekly auto-backup (JSON + per-table CSVs) if >= 7 days elapsed.
  Future<bool> runWeeklyAutoBackupIfDue() async {
    final state = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    final lastMs = state?.lastAutoBackupAt;
    const sevenDaysMs = 7 * 24 * 60 * 60 * 1000;
    if (lastMs != null && (nowMs - lastMs) < sevenDaysMs) {
      return false;
    }
    await createAutoBackupSnapshot();
    return true;
  }

  /// Exports every data table into [targetDir] as individual `.csv` files.
  Future<Directory> exportAllTablesAsCsvDirectory(Directory targetDir) async {
    if (!targetDir.existsSync()) targetDir.createSync(recursive: true);

    Future<void> writeTableCsv(
      String fileName,
      List<Map<String, dynamic>> rows,
    ) async {
      final csvText = _mapsToCsv(rows);
      await File(p.join(targetDir.path, fileName)).writeAsString(csvText);
    }

    await writeTableCsv(
      'habits.csv',
      (await _db.select(_db.habits).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'habit_logs.csv',
      (await _db.select(_db.habitLogs).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'categories.csv',
      (await _db.select(_db.categories).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'app_settings.csv',
      (await _db.select(_db.appSettingsTable).get())
          .map((e) => e.toJson())
          .toList(),
    );
    await writeTableCsv(
      'study_doubts.csv',
      (await _db.select(_db.studyDoubts).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'priority_mock_alerts.csv',
      (await _db.select(_db.priorityMockAlerts).get())
          .map((e) => e.toJson())
          .toList(),
    );
    await writeTableCsv(
      'subjects.csv',
      (await _db.select(_db.subjects).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'chapters.csv',
      (await _db.select(_db.chapters).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'time_sessions.csv',
      (await _db.select(_db.timeSessions).get())
          .map((e) => e.toJson())
          .toList(),
    );
    await writeTableCsv(
      'test_attempts.csv',
      (await _db.select(_db.testAttempts).get())
          .map((e) => e.toJson())
          .toList(),
    );
    await writeTableCsv(
      'error_notes.csv',
      (await _db.select(_db.errorNotes).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'exercises.csv',
      (await _db.select(_db.exercises).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'workout_sessions.csv',
      (await _db.select(_db.workoutSessions).get())
          .map((e) => e.toJson())
          .toList(),
    );
    await writeTableCsv(
      'set_entries.csv',
      (await _db.select(_db.setEntries).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'exam_goals.csv',
      (await _db.select(_db.examGoals).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'exam_phases.csv',
      (await _db.select(_db.examPhases).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'time_blocks.csv',
      (await _db.select(_db.timeBlocks).get()).map((e) => e.toJson()).toList(),
    );
    await writeTableCsv(
      'period_reviews.csv',
      (await _db.select(_db.periodReviews).get())
          .map((e) => e.toJson())
          .toList(),
    );
    await writeTableCsv(
      'habit_templates.csv',
      (await _db.select(_db.habitTemplates).get())
          .map((e) => e.toJson())
          .toList(),
    );

    return targetDir;
  }

  static String _mapsToCsv(List<Map<String, dynamic>> rows) {
    if (rows.isEmpty) return '';
    final headers = rows.first.keys.toList();
    final matrix = <List<Object?>>[
      headers,
      for (final row in rows) [for (final h in headers) row[h] ?? ''],
    ];
    return csv.encode(matrix);
  }

  Future<List<File>> listAutoBackups() async {
    final dir = await getApplicationSupportDirectory();
    final backupDir = Directory(p.join(dir.path, 'backups'));
    if (!backupDir.existsSync()) return const [];
    final files = backupDir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.json'))
        .toList()
      ..sort((a, b) => b.path.compareTo(a.path));
    return files;
  }

  /// Deletes a local auto-backup JSON file and its paired `csv_<stamp>` folder if present.
  Future<void> deleteAutoBackup(File jsonFile) async {
    if (jsonFile.existsSync()) {
      await jsonFile.delete();
    }
    final name = p.basenameWithoutExtension(jsonFile.path);
    if (name.startsWith('backup_')) {
      final stamp = name.substring('backup_'.length);
      final csvDir = Directory(p.join(p.dirname(jsonFile.path), 'csv_$stamp'));
      if (csvDir.existsSync()) {
        await csvDir.delete(recursive: true);
      }
    }
  }
}
