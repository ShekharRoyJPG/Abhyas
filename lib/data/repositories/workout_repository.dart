import 'package:drift/drift.dart';

import '../db/database.dart';

class WorkoutRepository {
  WorkoutRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  Stream<List<ExerciseRow>> watchExercises() {
    return (_db.select(_db.exercises)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Stream<List<WorkoutSessionRow>> watchWorkouts() {
    return (_db.select(_db.workoutSessions)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.dateKey)]))
        .watch();
  }

  Stream<List<SetEntryRow>> watchAllSets() {
    return (_db.select(_db.setEntries)..where((t) => t.deletedAt.isNull()))
        .watch();
  }

  Future<void> upsertExercise({
    required String id,
    required String name,
    required double startKg,
    required double goal1Rm,
    double sortOrder = 0,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.into(_db.exercises).insertOnConflictUpdate(
          ExercisesCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            name: Value(name),
            startKg: Value(startKg),
            goal1Rm: Value(goal1Rm),
            sortOrder: Value(sortOrder),
          ),
        );
  }

  Future<void> logWorkoutWithSets({
    required String sessionId,
    required String dateKey,
    required String splitKey,
    required int durationMinutes,
    int? energy,
    String? notes,
    required List<({String id, String exerciseId, double weightKg, int reps})>
        sets,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.transaction(() async {
      await _db.into(_db.workoutSessions).insertOnConflictUpdate(
            WorkoutSessionsCompanion(
              id: Value(sessionId),
              updatedAt: Value(now),
              deletedAt: const Value(null),
              deviceId: Value(devId),
              isDirty: const Value(true),
              dateKey: Value(dateKey),
              splitKey: Value(splitKey),
              durationMinutes: Value(durationMinutes),
              energy: Value(energy),
              notes: Value(notes),
            ),
          );

      for (var i = 0; i < sets.length; i++) {
        final s = sets[i];
        await _db.into(_db.setEntries).insertOnConflictUpdate(
              SetEntriesCompanion(
                id: Value(s.id),
                updatedAt: Value(now),
                deletedAt: const Value(null),
                deviceId: Value(devId),
                isDirty: const Value(true),
                workoutSessionId: Value(sessionId),
                exerciseId: Value(s.exerciseId),
                weightKg: Value(s.weightKg),
                reps: Value(s.reps),
                sortOrder: Value(i.toDouble()),
              ),
            );
      }
    });
  }
}
