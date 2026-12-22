import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../db/database.dart';

/// Local-only repository for 60-second reminder test logs (last 30 entries).
class ReminderHealthRepository {
  ReminderHealthRepository(this._db);

  final AppDatabase _db;

  Stream<List<ReminderHealthLogRow>> watchRecentLogs() {
    return (_db.select(_db.reminderHealthLogs)
          ..orderBy([(t) => OrderingTerm.desc(t.checkedAtUtc)])
          ..limit(30))
        .watch();
  }

  Future<String> recordCheck({
    required int scheduledAtUtc,
    required int checkedAtUtc,
    required int notificationId,
    required bool deliveredByOs,
    bool? userConfirmed,
    String? note,
  }) async {
    final id = const Uuid().v4();
    await _db.transaction(() async {
      await _db.into(_db.reminderHealthLogs).insert(
            ReminderHealthLogsCompanion.insert(
              id: id,
              scheduledAtUtc: scheduledAtUtc,
              checkedAtUtc: checkedAtUtc,
              notificationId: notificationId,
              deliveredByOs: Value(deliveredByOs),
              userConfirmed: Value(userConfirmed),
              note: Value(note),
            ),
          );

      // Keep only the most recent 30 entries.
      final all = await (_db.select(_db.reminderHealthLogs)
            ..orderBy([(t) => OrderingTerm.desc(t.checkedAtUtc)]))
          .get();
      if (all.length > 30) {
        final staleIds = all.skip(30).map((e) => e.id).toList();
        await (_db.delete(_db.reminderHealthLogs)
              ..where((t) => t.id.isIn(staleIds)))
            .go();
      }
    });
    return id;
  }

  Future<void> setUserConfirmation(String id, bool confirmed) async {
    await (_db.update(_db.reminderHealthLogs)..where((t) => t.id.equals(id)))
        .write(ReminderHealthLogsCompanion(userConfirmed: Value(confirmed)));
  }
}
