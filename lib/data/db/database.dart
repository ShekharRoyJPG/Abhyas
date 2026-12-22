import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_constants.dart';
import '../../domain/models/enums.dart';
import 'converters.dart';
import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    Categories,
    Habits,
    HabitLogs,
    AppSettingsTable,
    Subjects,
    Chapters,
    TimeSessions,
    TestAttempts,
    ErrorNotes,
    Exercises,
    WorkoutSessions,
    SetEntries,
    ExamGoals,
    ExamPhases,
    TimeBlocks,
    PeriodReviews,
    HabitTemplates,
    DeviceStateTable,
    SyncCursors,
    TimerStates,
    ReminderHealthLogs,
    StudyDoubts,
    PriorityMockAlerts,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  /// Opens an in-memory SQLite database for unit and migration tests.
  factory AppDatabase.inMemory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
          await _seedInitialRows();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(reminderHealthLogs);
          }
          if (from < 3) {
            await m.createTable(studyDoubts);
            await m.createTable(priorityMockAlerts);
          }
          if (from < 4) {
            await m.addColumn(deviceStateTable, deviceStateTable.userName);
            await m.addColumn(deviceStateTable, deviceStateTable.hasSeenTutorial);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
          if (!details.wasCreated) {
            await _createIndexes();
          }
          // Enable WAL mode for concurrent reads and crash-safe writes.
          await customStatement('PRAGMA journal_mode = WAL;');
          await customStatement('PRAGMA synchronous = NORMAL;');
        },
      );

  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS idx_habit_logs_habit_date '
      'ON habit_logs (habit_id, date_key);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_habit_logs_date_key '
      'ON habit_logs (date_key);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_habits_active_sort '
      'ON habits (is_archived, deleted_at, sort_order);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_time_sessions_date_key '
      'ON time_sessions (date_key);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_time_sessions_subject '
      'ON time_sessions (subject_id, date_key);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_chapters_subject '
      'ON chapters (subject_id, sort_order);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_set_entries_workout '
      'ON set_entries (workout_session_id);',
    );
  }

  Future<void> _seedInitialRows() async {
    final existingDevice = await (select(deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    final deviceId = existingDevice?.deviceId ?? const Uuid().v4();

    if (existingDevice == null) {
      await into(deviceStateTable).insert(
        DeviceStateTableCompanion.insert(
          id: 'local',
          deviceId: deviceId,
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }

    await into(appSettingsTable).insert(
      AppSettingsTableCompanion.insert(
        id: 'app',
        updatedAt: DateTime.now().toUtc().millisecondsSinceEpoch,
        deviceId: deviceId,
        isDirty: const Value(false),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, AppConstants.databaseFileName));
    return NativeDatabase.createInBackground(file);
  });
}
