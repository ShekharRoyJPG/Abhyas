import 'package:csv/csv.dart';

class CsvColumnMapping {
  const CsvColumnMapping({
    required this.habitNameColumn,
    required this.dateColumn,
    required this.valueColumn,
    this.statusColumn,
    this.noteColumn,
    this.moodColumn,
  });

  final int habitNameColumn;
  final int dateColumn;
  final int valueColumn;
  final int? statusColumn;
  final int? noteColumn;
  final int? moodColumn;
}

class ParsedCsvLogRow {
  const ParsedCsvLogRow({
    required this.habitName,
    required this.dateKey,
    required this.value,
    this.status = 'normal',
    this.note,
    this.mood,
  });

  final String habitName;
  final String dateKey;
  final double value;
  final String status;
  final String? note;
  final int? mood;
}

/// Pure-Dart CSV encoder/decoder for `habits.csv` and `logs.csv` (Section 11).
abstract final class AppCsvCodec {
  static String encodeHabits(List<Map<String, dynamic>> habits) {
    final rows = <List<Object?>>[
      ['id', 'name', 'trackingMode', 'targetValue', 'unit', 'startDate', 'isArchived'],
      for (final h in habits)
        [
          h['id'],
          h['name'],
          h['trackingMode'],
          h['targetValue'],
          h['unit'] ?? '',
          h['startDate'],
          h['isArchived'],
        ],
    ];
    return csv.encode(rows);
  }

  static String encodeLogs({
    required List<Map<String, dynamic>> logs,
    required Map<String, String> habitNamesById,
  }) {
    final rows = <List<Object?>>[
      ['habitName', 'habitId', 'dateKey', 'value', 'status', 'note', 'mood'],
      for (final l in logs)
        [
          habitNamesById[l['habitId']] ?? '',
          l['habitId'],
          l['dateKey'],
          l['value'],
          l['status'],
          l['note'] ?? '',
          l['mood'] ?? '',
        ],
    ];
    return csv.encode(rows);
  }

  static List<List<dynamic>> decodeRows(String rawCsv) => csv.decode(rawCsv);

  static ({List<ParsedCsvLogRow> rows, int skipped}) parseMappedLogs(
    List<List<dynamic>> rawRows,
    CsvColumnMapping mapping, {
    bool hasHeader = true,
  }) {
    final startIdx = hasHeader ? 1 : 0;
    final parsed = <ParsedCsvLogRow>[];
    var skipped = 0;

    for (var i = startIdx; i < rawRows.length; i++) {
      final row = rawRows[i];
      if (mapping.habitNameColumn >= row.length ||
          mapping.dateColumn >= row.length ||
          mapping.valueColumn >= row.length) {
        skipped++;
        continue;
      }

      final habitName = row[mapping.habitNameColumn].toString().trim();
      final dateKey = row[mapping.dateColumn].toString().trim();
      final value = double.tryParse(row[mapping.valueColumn].toString().trim());
      if (habitName.isEmpty ||
          !RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(dateKey) ||
          value == null) {
        skipped++;
        continue;
      }

      final status = mapping.statusColumn != null &&
              mapping.statusColumn! < row.length
          ? row[mapping.statusColumn!].toString().trim()
          : 'normal';
      final noteRaw =
          mapping.noteColumn != null && mapping.noteColumn! < row.length
              ? row[mapping.noteColumn!].toString().trim()
              : '';
      final moodRaw =
          mapping.moodColumn != null && mapping.moodColumn! < row.length
              ? int.tryParse(row[mapping.moodColumn!].toString().trim())
              : null;

      parsed.add(
        ParsedCsvLogRow(
          habitName: habitName,
          dateKey: dateKey,
          value: value,
          status: status.isEmpty ? 'normal' : status,
          note: noteRaw.isEmpty ? null : noteRaw,
          mood: moodRaw,
        ),
      );
    }

    return (rows: parsed, skipped: skipped);
  }
}
