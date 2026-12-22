import 'dart:convert';
import 'package:drift/drift.dart';

import '../../domain/models/enums.dart';
import '../../domain/models/study_and_fitness.dart';
import '../db/database.dart';

class TestRepository {
  TestRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  Stream<List<TestAttemptRow>> watchTestAttempts() {
    return (_db.select(_db.testAttempts)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.dateKey)]))
        .watch();
  }

  Stream<List<ErrorNoteRow>> watchErrorNotes({bool onlyUnresolved = false}) {
    return (_db.select(_db.errorNotes)
          ..where((t) {
            final active = t.deletedAt.isNull();
            return onlyUnresolved ? active & t.resolved.equals(false) : active;
          })
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Future<void> upsertTestAttempt(TestAttempt attempt) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    final sectionsEncoded = jsonEncode([
      for (final s in attempt.sections)
        {
          'subjectId': s.subjectId,
          'score': s.score,
          'maxScore': s.maxScore,
          'attempted': s.attempted,
          'correct': s.correct,
          'wrong': s.wrong,
          'timeSeconds': s.timeSeconds,
        },
    ]);
    await _db.into(_db.testAttempts).insertOnConflictUpdate(
          TestAttemptsCompanion(
            id: Value(attempt.id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            dateKey: Value(attempt.dateKey),
            platformName: Value(attempt.platformName),
            examTier: Value(attempt.examTier),
            sectionsJson: Value(sectionsEncoded),
            total: Value(attempt.total),
            maxScore: Value(attempt.maxScore),
            scorePercent: Value(attempt.scorePercent),
            accuracyPercent: Value(attempt.accuracyPercent),
            percentile: Value(attempt.percentile),
            topLeak: Value(attempt.topLeak),
            actionItemsJson: Value(attempt.actionItems),
          ),
        );
  }

  Future<void> upsertErrorNote({
    required String id,
    String? testId,
    required String subjectId,
    required String topic,
    MistakeType mistakeType = MistakeType.conceptGap,
    required String note,
    bool resolved = false,
    String? revisitOn,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.into(_db.errorNotes).insertOnConflictUpdate(
          ErrorNotesCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            testId: Value(testId),
            subjectId: Value(subjectId),
            topic: Value(topic),
            mistakeType: Value(mistakeType),
            note: Value(note),
            resolved: Value(resolved),
            revisitOn: Value(revisitOn),
          ),
        );
  }

  Future<void> toggleErrorResolved(String id, bool resolved) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.errorNotes)..where((t) => t.id.equals(id))).write(
      ErrorNotesCompanion(
        resolved: Value(resolved),
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
      ),
    );
  }
}
