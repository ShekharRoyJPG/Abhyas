import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../db/database.dart';

class DoubtAndMockAlertRepository {
  DoubtAndMockAlertRepository(this._db);

  final AppDatabase _db;

  Stream<List<StudyDoubtRow>> watchDoubts() {
    return (_db.select(_db.studyDoubts)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.asc(t.isSolved),
            (t) => OrderingTerm.desc(t.updatedAtUtc),
          ]))
        .watch();
  }

  Future<void> upsertDoubt({
    String? id,
    required String title,
    String? details,
    String? imagePath,
    required int reminderMinutes,
    bool isSolved = false,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final rowId = id ?? const Uuid().v4();
    await _db.into(_db.studyDoubts).insertOnConflictUpdate(
          StudyDoubtsCompanion(
            id: Value(rowId),
            title: Value(title),
            details: Value(details),
            imagePath: Value(imagePath),
            reminderMinutes: Value(reminderMinutes),
            isSolved: Value(isSolved),
            createdAtUtc: Value(now),
            updatedAtUtc: Value(now),
            deletedAt: const Value(null),
          ),
        );
  }

  Future<void> setDoubtSolved(String id, bool solved) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (_db.update(_db.studyDoubts)..where((t) => t.id.equals(id))).write(
      StudyDoubtsCompanion(
        isSolved: Value(solved),
        updatedAtUtc: Value(now),
      ),
    );
  }

  Future<void> deleteDoubt(String id) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (_db.update(_db.studyDoubts)..where((t) => t.id.equals(id))).write(
      StudyDoubtsCompanion(
        deletedAt: Value(now),
        updatedAtUtc: Value(now),
      ),
    );
  }

  Stream<List<PriorityMockAlertRow>> watchPriorityMockAlerts() {
    return (_db.select(_db.priorityMockAlerts)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.asc(t.isCompleted),
            (t) => OrderingTerm.desc(t.updatedAtUtc),
          ]))
        .watch();
  }

  Future<void> upsertPriorityMockAlert({
    String? id,
    required String title,
    required int reminderMinutes,
    int? daysMask,
    required bool isAlarmMode,
    bool isCompleted = false,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final rowId = id ?? const Uuid().v4();
    await _db.into(_db.priorityMockAlerts).insertOnConflictUpdate(
          PriorityMockAlertsCompanion(
            id: Value(rowId),
            title: Value(title),
            reminderMinutes: Value(reminderMinutes),
            daysMask: Value(daysMask),
            isAlarmMode: Value(isAlarmMode),
            isCompleted: Value(isCompleted),
            updatedAtUtc: Value(now),
            deletedAt: const Value(null),
          ),
        );
  }

  Future<void> setMockAlertCompleted(String id, bool completed) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (_db.update(_db.priorityMockAlerts)..where((t) => t.id.equals(id)))
        .write(
      PriorityMockAlertsCompanion(
        isCompleted: Value(completed),
        updatedAtUtc: Value(now),
      ),
    );
  }

  Future<void> deletePriorityMockAlert(String id) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await (_db.update(_db.priorityMockAlerts)..where((t) => t.id.equals(id)))
        .write(
      PriorityMockAlertsCompanion(
        deletedAt: Value(now),
        updatedAtUtc: Value(now),
      ),
    );
  }
}
