import 'package:drift/drift.dart';

import '../db/database.dart';
import 'firebase_config_parser.dart';
import 'sync_backend.dart';
import 'sync_merge.dart';

class SyncRunSummary {
  const SyncRunSummary({
    required this.uploaded,
    required this.downloaded,
    required this.conflictsResolved,
    required this.ranAtUtc,
  });

  final int uploaded;
  final int downloaded;
  final int conflictsResolved;
  final DateTime ranAtUtc;
}

class _SyncedCollectionSpec {
  const _SyncedCollectionSpec({
    required this.collectionName,
    required this.table,
    required this.fromJson,
  });

  final String collectionName;
  final TableInfo<Table, dynamic> table;
  final Insertable<dynamic> Function(Map<String, dynamic>) fromJson;
}

class SyncEngine {
  SyncEngine(this._db, this._backend);

  final AppDatabase _db;
  final SyncBackend _backend;

  List<_SyncedCollectionSpec> get _specs => [
        _SyncedCollectionSpec(
          collectionName: 'categories',
          table: _db.categories,
          fromJson: CategoryRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'habits',
          table: _db.habits,
          fromJson: HabitRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'logs',
          table: _db.habitLogs,
          fromJson: HabitLogRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'settings',
          table: _db.appSettingsTable,
          fromJson: AppSettingsRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'subjects',
          table: _db.subjects,
          fromJson: SubjectRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'chapters',
          table: _db.chapters,
          fromJson: ChapterRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'timeSessions',
          table: _db.timeSessions,
          fromJson: TimeSessionRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'testAttempts',
          table: _db.testAttempts,
          fromJson: TestAttemptRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'errorNotes',
          table: _db.errorNotes,
          fromJson: ErrorNoteRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'exercises',
          table: _db.exercises,
          fromJson: ExerciseRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'workoutSessions',
          table: _db.workoutSessions,
          fromJson: WorkoutSessionRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'setEntries',
          table: _db.setEntries,
          fromJson: SetEntryRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'examGoals',
          table: _db.examGoals,
          fromJson: ExamGoalRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'examPhases',
          table: _db.examPhases,
          fromJson: ExamPhaseRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'timeBlocks',
          table: _db.timeBlocks,
          fromJson: TimeBlockRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'periodReviews',
          table: _db.periodReviews,
          fromJson: PeriodReviewRow.fromJson,
        ),
        _SyncedCollectionSpec(
          collectionName: 'habitTemplates',
          table: _db.habitTemplates,
          fromJson: HabitTemplateRow.fromJson,
        ),
      ];

  Future<SyncRunSummary> syncNow(FirebaseWebConfig config) async {
    var uploaded = 0;
    var downloaded = 0;
    var conflicts = 0;

    // 1. Push dirty rows per collection (chunks of 200 inside backend)
    for (final spec in _specs) {
      final dirtyRows = await (_db.select(spec.table)
            ..where((t) => _isDirtyCol(spec.table).equals(true)))
          .get();

      if (dirtyRows.isEmpty) continue;

      final writes = <RemoteDocument>[];
      final snapshotUpdatedAt = <String, int>{};

      for (final row in dirtyRows) {
        final json = (row as DataClass).toJson()..remove('isDirty');
        final id = json['id'] as String;
        final updatedAt = (json['updatedAt'] as num).toInt();
        snapshotUpdatedAt[id] = updatedAt;
        writes.add(RemoteDocument(id: id, data: json));
      }

      await _backend.commitWrites(
        config: config,
        collection: spec.collectionName,
        writes: writes,
      );
      uploaded += writes.length;

      // Clear isDirty only if updatedAt is unchanged since read (Section 10.5)
      await _db.transaction(() async {
        for (final entry in snapshotUpdatedAt.entries) {
          await _db.customUpdate(
            'UPDATE ${spec.table.actualTableName} SET is_dirty = 0 '
            'WHERE id = ? AND updated_at = ?',
            variables: [
              Variable.withString(entry.key),
              Variable.withInt(entry.value),
            ],
            updates: {spec.table},
          );
        }
      });
    }

    // 2. Pull updated rows per collection inside one transaction
    for (final spec in _specs) {
      final cursorRow = await (_db.select(_db.syncCursors)
            ..where((t) => t.collectionName.equals(spec.collectionName)))
          .getSingleOrNull();
      var cursor = cursorRow?.lastSyncedUpdatedAt ?? 0;

      while (true) {
        final batch = await _backend.pullUpdated(
          config: config,
          collection: spec.collectionName,
          afterUpdatedAt: cursor,
        );
        if (batch.isEmpty) break;

        var maxSeen = cursor;
        await _db.transaction(() async {
          for (final doc in batch) {
            final remoteUpdatedAt = (doc.data['updatedAt'] as num?)?.toInt() ?? 0;
            final remoteDeviceId = (doc.data['deviceId'] ?? '').toString();
            if (remoteUpdatedAt > maxSeen) maxSeen = remoteUpdatedAt;

            final localRow = await _db
                .customSelect(
                  'SELECT updated_at, device_id, is_dirty FROM ${spec.table.actualTableName} WHERE id = ?',
                  variables: [Variable.withString(doc.id)],
                )
                .getSingleOrNull();

            if (localRow != null) {
              final localUpdated = localRow.read<int>('updated_at');
              final localDevice = localRow.read<String>('device_id');
              final localDirty = localRow.read<int>('is_dirty') == 1;
              if (localDirty) conflicts++;

              final winner = SyncMerge.resolve(
                localUpdatedAt: localUpdated,
                localDeviceId: localDevice,
                remoteUpdatedAt: remoteUpdatedAt,
                remoteDeviceId: remoteDeviceId,
              );
              if (winner == MergeWinner.local) continue;
            }

            final insertable = spec.fromJson({
              ...doc.data,
              'id': doc.id,
              'isDirty': false,
            });
            await _db.into(spec.table).insertOnConflictUpdate(insertable);
            downloaded++;
          }

          await _db.into(_db.syncCursors).insertOnConflictUpdate(
                SyncCursorsCompanion(
                  collectionName: Value(spec.collectionName),
                  lastSyncedUpdatedAt: Value(maxSeen),
                ),
              );
        });

        cursor = maxSeen;
        if (batch.length < 200) break;
      }
    }

    return SyncRunSummary(
      uploaded: uploaded,
      downloaded: downloaded,
      conflictsResolved: conflicts,
      ranAtUtc: DateTime.now().toUtc(),
    );
  }

  /// Marks all local rows dirty and resets sync cursors when switching projects.
  Future<void> resetForNewProject() async {
    await _db.transaction(() async {
      await _db.delete(_db.syncCursors).go();
      for (final spec in _specs) {
        await _db.customUpdate(
          'UPDATE ${spec.table.actualTableName} SET is_dirty = 1',
          updates: {spec.table},
        );
      }
    });
  }

  GeneratedColumn<bool> _isDirtyCol(TableInfo<Table, dynamic> table) {
    return table.columnsByName['is_dirty']! as GeneratedColumn<bool>;
  }
}
