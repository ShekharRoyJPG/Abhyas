import 'package:drift/drift.dart';

import '../../domain/models/enums.dart';
import '../db/database.dart';

class StudyRepository {
  StudyRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  Stream<List<SubjectRow>> watchSubjects() {
    return (_db.select(_db.subjects)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Stream<List<ChapterRow>> watchChapters(String subjectId) {
    return (_db.select(_db.chapters)
          ..where((t) => t.deletedAt.isNull() & t.subjectId.equals(subjectId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Stream<List<ChapterRow>> watchAllChapters() {
    return (_db.select(_db.chapters)
          ..where((t) => t.deletedAt.isNull()))
        .watch();
  }

  Stream<List<TimeSessionRow>> watchTimeSessions() {
    return (_db.select(_db.timeSessions)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.startAt)]))
        .watch();
  }

  Future<void> upsertSubject({
    required String id,
    required String name,
    required int colorValue,
    double annualHourGoal = 0,
    double monthlyHourGoal = 0,
    String? focusNote,
    double sortOrder = 0,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.into(_db.subjects).insertOnConflictUpdate(
          SubjectsCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            name: Value(name),
            colorValue: Value(colorValue),
            annualHourGoal: Value(annualHourGoal),
            monthlyHourGoal: Value(monthlyHourGoal),
            focusNote: Value(focusNote),
            sortOrder: Value(sortOrder),
          ),
        );
  }

  Future<void> upsertChapter({
    required String id,
    required String subjectId,
    required String name,
    ChapterStatus status = ChapterStatus.notStarted,
    double sortOrder = 0,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    final isDone = status == ChapterStatus.done ||
        status == ChapterStatus.revised ||
        status == ChapterStatus.mastered;
    await _db.into(_db.chapters).insertOnConflictUpdate(
          ChaptersCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            subjectId: Value(subjectId),
            name: Value(name),
            status: Value(status),
            doneAt: Value(isDone ? now : null),
            sortOrder: Value(sortOrder),
          ),
        );
  }

  Future<void> logTimeSession({
    required String id,
    String? habitId,
    required String dateKey,
    required DateTime startAt,
    required DateTime endAt,
    int breakMinutes = 0,
    required int netSeconds,
    String? subjectId,
    SessionBlockTag blockTag = SessionBlockTag.day,
    int? focusRating,
    bool dnd = false,
    int pomodoros = 0,
    String? note,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.into(_db.timeSessions).insertOnConflictUpdate(
          TimeSessionsCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            habitId: Value(habitId),
            dateKey: Value(dateKey),
            startAt: Value(startAt.toUtc().millisecondsSinceEpoch),
            endAt: Value(endAt.toUtc().millisecondsSinceEpoch),
            breakMinutes: Value(breakMinutes),
            netSeconds: Value(netSeconds),
            subjectId: Value(subjectId),
            blockTag: Value(blockTag),
            focusRating: Value(focusRating),
            dnd: Value(dnd),
            pomodoros: Value(pomodoros),
            note: Value(note),
          ),
        );
  }
}
