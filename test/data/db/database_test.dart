import 'package:drift/drift.dart' hide isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/domain/models/enums.dart';
import 'package:habit_tracker/features/onboarding/user_profile_provider.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.inMemory();
  });

  tearDown(() async {
    await db.close();
  });

  test('initializes schema, indexes, and default seeded rows', () async {
    final device = await (db.select(db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    expect(device, isNotNull);
    expect(device!.deviceId, isNotEmpty);

    final settings = await (db.select(db.appSettingsTable)
          ..where((t) => t.id.equals('app')))
        .getSingleOrNull();
    expect(settings, isNotNull);
    expect(settings!.dayRolloverHour, 4);
    expect(settings.pointsAndBadgesEnabled, isFalse);

    final indexes = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index' AND name LIKE 'idx_%'",
        )
        .get();
    final indexNames = indexes.map((r) => r.read<String>('name')).toSet();
    expect(indexNames, containsAll([
      'idx_habit_logs_habit_date',
      'idx_habit_logs_date_key',
      'idx_habits_active_sort',
      'idx_time_sessions_date_key',
      'idx_time_sessions_subject',
      'idx_chapters_subject',
      'idx_set_entries_workout',
    ]));
  });

  test('persists habits across all 13 tracking modes and enforces log uniqueness',
      () async {
    const now = 1700000000000;
    await db.into(db.categories).insert(
          CategoriesCompanion.insert(
            id: 'cat-1',
            updatedAt: now,
            deviceId: 'dev-1',
            name: 'SSC Core',
            colorValue: 0xFF4F46E5,
            iconKey: 'book',
            weight: const Value(1.5),
          ),
        );

    for (final mode in TrackingMode.values) {
      await db.into(db.habits).insert(
            HabitsCompanion.insert(
              id: 'hab-${mode.name}',
              updatedAt: now,
              deviceId: 'dev-1',
              name: 'Habit ${mode.name}',
              iconKey: 'check',
              colorValue: 0xFF10B981,
              categoryId: const Value('cat-1'),
              trackingMode: Value(mode),
              startDate: '2027-01-01',
            ),
          );
    }

    final habits = await db.select(db.habits).get();
    expect(habits.length, TrackingMode.values.length);
    expect(
      habits.map((h) => h.trackingMode).toSet(),
      equals(TrackingMode.values.toSet()),
    );

    await db.into(db.habitLogs).insert(
          HabitLogsCompanion.insert(
            id: 'hab-checkbox_20270101',
            updatedAt: now,
            deviceId: 'dev-1',
            habitId: 'hab-checkbox',
            dateKey: '2027-01-01',
            value: const Value(1.0),
          ),
        );

    // Unique index on (habit_id, date_key) rejects duplicate day logs with different IDs.
    expect(
      () => db.into(db.habitLogs).insert(
            HabitLogsCompanion.insert(
              id: 'duplicate-id',
              updatedAt: now,
              deviceId: 'dev-1',
              habitId: 'hab-checkbox',
              dateKey: '2027-01-01',
              value: const Value(1.0),
            ),
          ),
      throwsException,
    );
  });

  test('persists section 17.3 exam, workout, timeblock, and timer tables',
      () async {
    const now = 1700000000000;

    await db.into(db.subjects).insert(
          SubjectsCompanion.insert(
            id: 'sub-quant',
            updatedAt: now,
            deviceId: 'dev-1',
            name: 'Quant',
            colorValue: 0xFF3B82F6,
            annualHourGoal: const Value(900),
            monthlyHourGoal: const Value(75),
          ),
        );

    await db.into(db.chapters).insert(
          ChaptersCompanion.insert(
            id: 'ch-1',
            updatedAt: now,
            deviceId: 'dev-1',
            subjectId: 'sub-quant',
            name: 'Percentage',
            status: const Value(ChapterStatus.done),
          ),
        );

    await db.into(db.exercises).insert(
          ExercisesCompanion.insert(
            id: 'ex-bench',
            updatedAt: now,
            deviceId: 'dev-1',
            name: 'Bench Press',
            startKg: const Value(75),
            goal1Rm: const Value(105),
          ),
        );

    await db.into(db.workoutSessions).insert(
          WorkoutSessionsCompanion.insert(
            id: 'wo-1',
            updatedAt: now,
            deviceId: 'dev-1',
            dateKey: '2027-01-01',
            splitKey: 'push',
            durationMinutes: const Value(75),
          ),
        );

    await db.into(db.setEntries).insert(
          SetEntriesCompanion.insert(
            id: 'set-1',
            updatedAt: now,
            deviceId: 'dev-1',
            workoutSessionId: 'wo-1',
            exerciseId: 'ex-bench',
            weightKg: 75,
            reps: 5,
          ),
        );

    await db.into(db.examGoals).insert(
          ExamGoalsCompanion.insert(
            id: 'goal-1',
            updatedAt: now,
            deviceId: 'dev-1',
            examName: 'SSC CGL 2027',
            examDate: '2027-05-15',
          ),
        );

    await db.into(db.examPhases).insert(
          ExamPhasesCompanion.insert(
            id: 'phase-1',
            updatedAt: now,
            deviceId: 'dev-1',
            examGoalId: 'goal-1',
            name: 'Foundation',
            startDate: '2027-01-01',
            endDate: '2027-02-28',
          ),
        );

    await db.into(db.timeBlocks).insert(
          TimeBlocksCompanion.insert(
            id: 'tb-night-2',
            updatedAt: now,
            deviceId: 'dev-1',
            startMinutes: 23 * 60 + 45,
            endMinutes: 1 * 60 + 30, // Crosses midnight
            title: 'Night block 2',
          ),
        );

    final blocks = await db.select(db.timeBlocks).get();
    expect(blocks.single.title, 'Night block 2');
    expect(blocks.single.endMinutes < blocks.single.startMinutes, isTrue);
  });

  test('persists userName and hasSeenTutorial in device_state and detects existing data',
      () async {
    final initialDevice = await (db.select(db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingle();
    expect(initialDevice.userName, '');
    expect(initialDevice.hasSeenTutorial, isFalse);
    expect(await hasExistingUserData(db), isFalse);

    await (db.update(db.deviceStateTable)..where((t) => t.id.equals('local')))
        .write(
      const DeviceStateTableCompanion(
        userName: Value('Shekhar'),
        hasSeenTutorial: Value(true),
      ),
    );

    final updatedDevice = await (db.select(db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingle();
    expect(updatedDevice.userName, 'Shekhar');
    expect(updatedDevice.hasSeenTutorial, isTrue);

    await db.into(db.habits).insert(
          HabitsCompanion.insert(
            id: 'hab-existing',
            updatedAt: 1700000000000,
            deviceId: 'dev-1',
            name: 'Existing Habit',
            iconKey: 'check',
            colorValue: 0xFF10B981,
            startDate: '2027-01-01',
          ),
        );
    expect(await hasExistingUserData(db), isTrue);
  });
}
