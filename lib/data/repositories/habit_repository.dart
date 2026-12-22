import 'package:drift/drift.dart';

import '../../domain/models/habit.dart';
import '../db/database.dart';
import 'mappers.dart';

class HabitRepository {
  HabitRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  Stream<List<Habit>> watchActiveHabits() {
    final query = _db.select(_db.habits)
      ..where((t) => t.deletedAt.isNull() & t.isArchived.equals(false))
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]);
    return query.watch().map((rows) => rows.map(DbMappers.habitFromRow).toList());
  }

  Stream<List<Habit>> watchAllHabits({bool includeArchived = true}) {
    final query = _db.select(_db.habits)
      ..where((t) {
        final notDeleted = t.deletedAt.isNull();
        return includeArchived
            ? notDeleted
            : notDeleted & t.isArchived.equals(false);
      })
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]);
    return query.watch().map((rows) => rows.map(DbMappers.habitFromRow).toList());
  }

  Future<void> upsertHabit(Habit habit) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    final companion = DbMappers.habitToCompanion(
      habit,
      updatedAt: now,
      deviceId: devId,
    );
    await _db.into(_db.habits).insertOnConflictUpdate(companion);
  }

  Future<void> updateSortOrder(String habitId, double sortOrder) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.habits)..where((t) => t.id.equals(habitId))).write(
      HabitsCompanion(
        sortOrder: Value(sortOrder),
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
      ),
    );
  }

  Future<void> setArchived(String habitId, bool archived) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.habits)..where((t) => t.id.equals(habitId))).write(
      HabitsCompanion(
        isArchived: Value(archived),
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
      ),
    );
  }

  Future<void> setPausedRange(
    String habitId, {
    String? pausedFrom,
    String? pausedUntil,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.habits)..where((t) => t.id.equals(habitId))).write(
      HabitsCompanion(
        pausedFrom: Value(pausedFrom),
        pausedUntil: Value(pausedUntil),
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
      ),
    );
  }

  Future<void> softDeleteHabit(String habitId) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.habits)..where((t) => t.id.equals(habitId))).write(
      HabitsCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
      ),
    );
  }
}
