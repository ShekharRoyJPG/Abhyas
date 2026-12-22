import 'package:drift/drift.dart';

import '../../domain/models/enums.dart';
import '../db/database.dart';

class PeriodReviewRepository {
  PeriodReviewRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  Stream<PeriodReviewRow?> watchReview(
    ReviewPeriodType type,
    String periodKey,
  ) {
    final id = '${type.name}_$periodKey';
    return (_db.select(_db.periodReviews)
          ..where((t) => t.deletedAt.isNull() & t.id.equals(id)))
        .watchSingleOrNull();
  }

  Future<void> saveReview({
    required ReviewPeriodType type,
    required String periodKey,
    String? wins,
    String? leaks,
    String? nextFocus,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    final id = '${type.name}_$periodKey';
    await _db.into(_db.periodReviews).insertOnConflictUpdate(
          PeriodReviewsCompanion(
            id: Value(id),
            updatedAt: Value(now),
            deletedAt: const Value(null),
            deviceId: Value(devId),
            isDirty: const Value(true),
            periodType: Value(type),
            periodKey: Value(periodKey),
            wins: Value(wins),
            leaks: Value(leaks),
            nextFocus: Value(nextFocus),
          ),
        );
  }
}
