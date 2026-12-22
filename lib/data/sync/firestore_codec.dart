/// Pure-Dart typed-value codec for the Cloud Firestore REST API (Section 10.4).
abstract final class FirestoreCodec {
  static Map<String, dynamic> encodeValue(dynamic value) {
    if (value == null) return const {'nullValue': null};
    if (value is bool) return {'booleanValue': value};
    if (value is int) return {'integerValue': value.toString()};
    if (value is double) return {'doubleValue': value};
    if (value is DateTime) {
      return {'timestampValue': value.toUtc().toIso8601String()};
    }
    if (value is String) return {'stringValue': value};
    if (value is List) {
      return {
        'arrayValue': {
          'values': [for (final item in value) encodeValue(item)],
        },
      };
    }
    if (value is Map) {
      return {
        'mapValue': {
          'fields': {
            for (final entry in value.entries)
              entry.key.toString(): encodeValue(entry.value),
          },
        },
      };
    }
    return {'stringValue': value.toString()};
  }

  static dynamic decodeValue(Map<String, dynamic> typed) {
    if (typed.containsKey('nullValue')) return null;
    if (typed.containsKey('booleanValue')) return typed['booleanValue'] as bool;
    if (typed.containsKey('integerValue')) {
      return int.parse(typed['integerValue'].toString());
    }
    if (typed.containsKey('doubleValue')) {
      return (typed['doubleValue'] as num).toDouble();
    }
    if (typed.containsKey('timestampValue')) {
      return DateTime.parse(typed['timestampValue'] as String).toUtc();
    }
    if (typed.containsKey('stringValue')) return typed['stringValue'] as String;
    if (typed.containsKey('arrayValue')) {
      final arr = typed['arrayValue'] as Map<String, dynamic>? ?? const {};
      final values = arr['values'] as List? ?? const [];
      return [
        for (final v in values)
          if (v is Map) decodeValue(Map<String, dynamic>.from(v)),
      ];
    }
    if (typed.containsKey('mapValue')) {
      final map = typed['mapValue'] as Map<String, dynamic>? ?? const {};
      final fields = map['fields'] as Map? ?? const {};
      return {
        for (final entry in fields.entries)
          if (entry.value is Map)
            entry.key.toString(): decodeValue(
              Map<String, dynamic>.from(entry.value as Map),
            ),
      };
    }
    return null;
  }

  static Map<String, dynamic> encodeDocumentFields(Map<String, dynamic> data) => {
        for (final entry in data.entries)
          entry.key: encodeValue(entry.value),
      };

  static Map<String, dynamic> decodeDocumentFields(
    Map<String, dynamic> fields,
  ) =>
      {
        for (final entry in fields.entries)
          if (entry.value is Map)
            entry.key: decodeValue(
              Map<String, dynamic>.from(entry.value as Map),
            ),
      };
}
