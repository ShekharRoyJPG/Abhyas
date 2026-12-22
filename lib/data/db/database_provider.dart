import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'database.dart';

/// Singleton [AppDatabase] provider; closed automatically when container disposes.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
