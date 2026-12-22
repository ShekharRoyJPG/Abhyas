import 'dart:convert';
import 'package:drift/drift.dart';

import '../../domain/models/enums.dart';
import '../../domain/models/habit.dart';
import '../db/database.dart';
import 'mappers.dart';

/// Snapshot of a log before a mutation, enabling 5-second Undo (Section 7).
class LogUndoToken {
  const LogUndoToken({
    required this.logId,
    required this.previousLog,
  });

  final String logId;
  final HabitLog? previousLog;
}

class LogRepository {
  LogRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  static String deterministicId(String habitId, String dateKey) =>
      '${habitId}_${dateKey.replaceAll('-', '')}';

  Stream<Map<String, HabitLog>> watchLogsForDate(String dateKey) {
    final query = _db.select(_db.habitLogs)
      ..where((t) => t.deletedAt.isNull() & t.dateKey.equals(dateKey));
    return query.watch().map((rows) {
      return {
        for (final row in rows) row.habitId: DbMappers.logFromRow(row),
      };
    });
  }

  Stream<List<HabitLog>> watchLogsForHabit(String habitId) {
    final query = _db.select(_db.habitLogs)
      ..where((t) => t.deletedAt.isNull() & t.habitId.equals(habitId))
      ..orderBy([(t) => OrderingTerm.desc(t.dateKey)]);
    return query.watch().map((rows) => rows.map(DbMappers.logFromRow).toList());
  }

  Stream<List<HabitLog>> watchAllLogs() {
    final query = _db.select(_db.habitLogs)
      ..where((t) => t.deletedAt.isNull());
    return query.watch().map((rows) => rows.map(DbMappers.logFromRow).toList());
  }

  Future<void> softDeleteLog(String logId) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.habitLogs)..where((t) => t.id.equals(logId))).write(
      HabitLogsCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
      ),
    );
  }

  Future<HabitLog?> getLog(String habitId, String dateKey) async {
    final row = await (_db.select(_db.habitLogs)
          ..where(
            (t) =>
                t.deletedAt.isNull() &
                t.habitId.equals(habitId) &
                t.dateKey.equals(dateKey),
          ))
        .getSingleOrNull();
    return row == null ? null : DbMappers.logFromRow(row);
  }

  Future<LogUndoToken> upsertLog({
    required Habit habit,
    required String dateKey,
    required double value,
    LogStatus status = LogStatus.normal,
    String? note,
    int? mood,
    Map<String, bool>? checklistState,
    String? choiceKey,
    String? textValue,
    int? rating,
  }) async {
    final existing = await getLog(habit.id, dateKey);
    final logId = existing?.id ?? deterministicId(habit.id, dateKey);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();

    await _db.into(_db.habitLogs).insertOnConflictUpdate(
          HabitLogsCompanion(
            id: Value(logId),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            habitId: Value(habit.id),
            dateKey: Value(dateKey),
            value: Value(value),
            status: Value(status),
            targetSnapshot: Value(habit.targetValue),
            directionSnapshot: Value(habit.goalDirection),
            note: Value(note ?? existing?.note),
            mood: Value(mood ?? existing?.mood),
            completedAt: Value(status == LogStatus.normal ? now : null),
            checklistStateJson: Value(
              checklistState != null
                  ? jsonEncode(checklistState)
                  : (existing != null && existing.checklistState.isNotEmpty
                      ? jsonEncode(existing.checklistState)
                      : null),
            ),
            choiceKey: Value(choiceKey ?? existing?.choiceKey),
            textValue: Value(textValue ?? existing?.textValue),
            rating: Value(rating ?? existing?.rating),
          ),
        );

    return LogUndoToken(logId: logId, previousLog: existing);
  }

  Future<void> restoreUndo(LogUndoToken token) async {
    final prev = token.previousLog;
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();

    if (prev == null) {
      await (_db.delete(_db.habitLogs)..where((t) => t.id.equals(token.logId)))
          .go();
      return;
    }

    await _db.into(_db.habitLogs).insertOnConflictUpdate(
          HabitLogsCompanion(
            id: Value(prev.id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            habitId: Value(prev.habitId),
            dateKey: Value(prev.dateKey),
            value: Value(prev.value),
            status: Value(prev.status),
            targetSnapshot: Value(prev.targetSnapshot),
            directionSnapshot: Value(prev.directionSnapshot),
            note: Value(prev.note),
            mood: Value(prev.mood),
            completedAt: Value(prev.completedAt),
            checklistStateJson: Value(
              prev.checklistState.isEmpty
                  ? null
                  : jsonEncode(prev.checklistState),
            ),
            choiceKey: Value(prev.choiceKey),
            textValue: Value(prev.textValue),
            rating: Value(prev.rating),
          ),
        );
  }
}
