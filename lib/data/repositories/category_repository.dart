import 'package:drift/drift.dart';

import '../../domain/models/habit.dart';
import '../db/database.dart';
import 'mappers.dart';

class CategoryRepository {
  CategoryRepository(this._db);

  final AppDatabase _db;

  Future<String> _deviceId() async {
    final row = await (_db.select(_db.deviceStateTable)
          ..where((t) => t.id.equals('local')))
        .getSingleOrNull();
    return row?.deviceId ?? 'local-device';
  }

  Stream<List<Category>> watchCategories() {
    final query = _db.select(_db.categories)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]);
    return query
        .watch()
        .map((rows) => rows.map(DbMappers.categoryFromRow).toList());
  }

  Future<void> upsertCategory(Category category) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await _db.into(_db.categories).insertOnConflictUpdate(
          CategoriesCompanion(
            id: Value(category.id),
            updatedAt: Value(now),
            deviceId: Value(devId),
            isDirty: const Value(true),
            name: Value(category.name),
            colorValue: Value(category.colorValue),
            iconKey: Value(category.iconKey),
            sortOrder: Value(category.sortOrder),
            weight: Value(category.weight),
          ),
        );
  }

  Future<void> softDeleteCategory(String categoryId) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final devId = await _deviceId();
    await (_db.update(_db.categories)..where((t) => t.id.equals(categoryId)))
        .write(
      CategoriesCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        deviceId: Value(devId),
        isDirty: const Value(true),
      ),
    );
  }
}
