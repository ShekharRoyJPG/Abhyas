import 'dart:convert';
import 'package:drift/drift.dart';

/// Stores a `List<String>` as a JSON-encoded text column.
class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) {
    if (fromDb.isEmpty) return const [];
    final decoded = jsonDecode(fromDb);
    if (decoded is List) {
      return decoded.map((e) => e.toString()).toList(growable: false);
    }
    return const [];
  }

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

/// Stores a `List<double>` as a JSON-encoded text column.
class DoubleListConverter extends TypeConverter<List<double>, String> {
  const DoubleListConverter();

  @override
  List<double> fromSql(String fromDb) {
    if (fromDb.isEmpty) return const [];
    final decoded = jsonDecode(fromDb);
    if (decoded is List) {
      return decoded
          .whereType<num>()
          .map((e) => e.toDouble())
          .toList(growable: false);
    }
    return const [];
  }

  @override
  String toSql(List<double> value) => jsonEncode(value);
}
