import 'package:drift/drift.dart';

import '../db/database.dart';

class PlannerRepository {
  PlannerRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  Stream<ExamGoalRow?> watchPrimaryExamGoal() {
    return (_db.select(_db.examGoals)
          ..where((t) => t.deletedAt.isNull())
          ..limit(1))
        .watchSingleOrNull();
  }

  Stream<List<ExamPhaseRow>> watchPhases() {
    return (_db.select(_db.examPhases)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.startDate)]))
        .watch();
  }

  Stream<List<TimeBlockRow>> watchTimeBlocks() {
    return (_db.select(_db.timeBlocks)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Future<void> upsertExamGoal({
    required String id,
    required String examName,
    required String examDate,
    double dailyStudyHoursGoal = 8.0,
    double nightStudyHoursGoal = 3.5,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.into(_db.examGoals).insertOnConflictUpdate(
          ExamGoalsCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            examName: Value(examName),
            examDate: Value(examDate),
            dailyStudyHoursGoal: Value(dailyStudyHoursGoal),
            nightStudyHoursGoal: Value(nightStudyHoursGoal),
          ),
        );
  }

  Future<void> upsertPhase({
    required String id,
    required String examGoalId,
    required String name,
    required String startDate,
    required String endDate,
    String? targetPresetJson,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.into(_db.examPhases).insertOnConflictUpdate(
          ExamPhasesCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            examGoalId: Value(examGoalId),
            name: Value(name),
            startDate: Value(startDate),
            endDate: Value(endDate),
            targetPresetJson: Value(targetPresetJson),
          ),
        );
  }

  Future<void> upsertTimeBlock({
    required String id,
    required int startMinutes,
    required int endMinutes,
    required String title,
    String? ruleText,
    String? linkedHabitId,
    int daysMask = 127,
    double sortOrder = 0,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.into(_db.timeBlocks).insertOnConflictUpdate(
          TimeBlocksCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            startMinutes: Value(startMinutes),
            endMinutes: Value(endMinutes),
            title: Value(title),
            ruleText: Value(ruleText),
            linkedHabitId: Value(linkedHabitId),
            daysMask: Value(daysMask),
            sortOrder: Value(sortOrder),
          ),
        );
  }

  Future<void> softDeleteTimeBlock(String id) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.timeBlocks)..where((t) => t.id.equals(id))).write(
      TimeBlocksCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
      ),
    );
  }
}
