import 'dart:typed_data';
import 'package:excel/excel.dart';

import '../../domain/engine/session_math.dart';
import '../../domain/models/habit.dart';
import '../../domain/models/study_and_fitness.dart';

class ParsedWorkbookData {
  const ParsedWorkbookData({
    required this.habitLogs,
    required this.testAttempts,
    required this.workouts,
    required this.nightSessions,
    required this.skippedRows,
  });

  final List<({String habitName, String dateKey, double value})> habitLogs;
  final List<TestAttempt> testAttempts;
  final List<({String dateKey, String splitKey, int durationMinutes, int? energy, String? notes})>
      workouts;
  final List<({String dateKey, String startHhMm, String endHhMm, int breakMinutes, bool dnd, int pomodoros, String? note})>
      nightSessions;
  final int skippedRows;
}

/// Pure-Dart 6-sheet `.xlsx` workbook codec matching Section 17 & 17.9.
abstract final class WorkbookCodec {
  static Uint8List encode({
    required List<Habit> habits,
    required List<HabitLog> logs,
    required List<TestAttempt> mocks,
    required List<({String dateKey, String splitKey, int durationMinutes, int? energy, String? notes})>
        workouts,
    required List<TimeSession> nightSessions,
    String examName = 'SSC CGL 2027',
    String examDate = '2027-05-15',
  }) {
    final excel = Excel.createExcel();
    excel.rename(excel.getDefaultSheet() ?? 'Sheet1', 'Dashboard');

    // 1. Dashboard
    final dash = excel['Dashboard'];
    dash.appendRow([TextCellValue('Metric'), TextCellValue('Value')]);
    dash.appendRow([TextCellValue('Exam'), TextCellValue(examName)]);
    dash.appendRow([TextCellValue('Exam Date'), TextCellValue(examDate)]);
    dash.appendRow([TextCellValue('Habits'), IntCellValue(habits.length)]);
    dash.appendRow([TextCellValue('Mocks'), IntCellValue(mocks.length)]);
    dash.appendRow([TextCellValue('Workouts'), IntCellValue(workouts.length)]);

    // 2. Habit Matrix
    final matrix = excel['Habit Matrix'];
    matrix.appendRow([
      TextCellValue('Date'),
      for (final h in habits) TextCellValue(h.name),
    ]);
    final logsByDateAndHabit = <String, Map<String, HabitLog>>{};
    for (final l in logs) {
      logsByDateAndHabit.putIfAbsent(l.dateKey, () => {})[l.habitId] = l;
    }
    final sortedDates = logsByDateAndHabit.keys.toList()..sort();
    for (final dk in sortedDates) {
      final dayMap = logsByDateAndHabit[dk]!;
      matrix.appendRow([
        TextCellValue(dk),
        for (final h in habits)
          dayMap[h.id] != null
              ? DoubleCellValue(dayMap[h.id]!.value)
              : IntCellValue(0),
      ]);
    }

    // 3. SSC & Mocks
    final mockSheet = excel['SSC & Mocks'];
    mockSheet.appendRow([
      TextCellValue('Date'),
      TextCellValue('Platform'),
      TextCellValue('Tier'),
      TextCellValue('Total'),
      TextCellValue('Max'),
      TextCellValue('Score %'),
      TextCellValue('Accuracy %'),
      TextCellValue('Percentile'),
      TextCellValue('Top Leak'),
    ]);
    for (final m in mocks) {
      mockSheet.appendRow([
        TextCellValue(m.dateKey),
        TextCellValue(m.platformName),
        TextCellValue(m.examTier),
        DoubleCellValue(m.total),
        DoubleCellValue(m.maxScore),
        DoubleCellValue(m.scorePercent),
        DoubleCellValue(m.accuracyPercent),
        m.percentile != null
            ? DoubleCellValue(m.percentile!)
            : TextCellValue(''),
        TextCellValue(m.topLeak ?? ''),
      ]);
    }

    // 4. Gym & Body
    final gymSheet = excel['Gym & Body'];
    gymSheet.appendRow([
      TextCellValue('Date'),
      TextCellValue('Split'),
      TextCellValue('Duration (min)'),
      TextCellValue('Energy'),
      TextCellValue('Notes'),
    ]);
    for (final w in workouts) {
      gymSheet.appendRow([
        TextCellValue(w.dateKey),
        TextCellValue(w.splitKey),
        IntCellValue(w.durationMinutes),
        w.energy != null ? IntCellValue(w.energy!) : TextCellValue(''),
        TextCellValue(w.notes ?? ''),
      ]);
    }

    // 5. Night Study
    final nightSheet = excel['Night Study'];
    nightSheet.appendRow([
      TextCellValue('Date'),
      TextCellValue('Start'),
      TextCellValue('End'),
      TextCellValue('Break (min)'),
      TextCellValue('Net Hours'),
      TextCellValue('DND'),
      TextCellValue('Pomodoros'),
      TextCellValue('Note'),
    ]);
    for (final s in nightSessions) {
      final startStr =
          '${s.startAt.hour.toString().padLeft(2, '0')}:${s.startAt.minute.toString().padLeft(2, '0')}';
      final endStr =
          '${s.endAt.hour.toString().padLeft(2, '0')}:${s.endAt.minute.toString().padLeft(2, '0')}';
      nightSheet.appendRow([
        TextCellValue(s.dateKey),
        TextCellValue(startStr),
        TextCellValue(endStr),
        IntCellValue(s.breakMinutes),
        DoubleCellValue(s.netSeconds / 3600.0),
        BoolCellValue(s.dnd),
        IntCellValue(s.pomodoros),
        TextCellValue(s.note ?? ''),
      ]);
    }

    // 6. Setup
    final setupSheet = excel['Setup'];
    setupSheet.appendRow([TextCellValue('Key'), TextCellValue('Value')]);
    setupSheet.appendRow([TextCellValue('examName'), TextCellValue(examName)]);
    setupSheet.appendRow([TextCellValue('examDate'), TextCellValue(examDate)]);

    final bytes = excel.save();
    return Uint8List.fromList(bytes ?? const []);
  }

  static ParsedWorkbookData decode(Uint8List bytes) {
    final excel = Excel.decodeBytes(bytes);
    var skipped = 0;

    final habitLogs = <({String habitName, String dateKey, double value})>[];
    final matrix = excel.tables['Habit Matrix'];
    if (matrix != null && matrix.rows.length > 1) {
      final header = matrix.rows.first;
      final habitNames = [
        for (var c = 1; c < header.length; c++)
          _cellStr(header[c]?.value).trim(),
      ];
      for (var r = 1; r < matrix.rows.length; r++) {
        final row = matrix.rows[r];
        final dk = _cellStr(row.firstOrNull?.value).trim();
        if (!_isValidDateKey(dk)) {
          skipped++;
          continue;
        }
        for (var c = 1; c < row.length && c - 1 < habitNames.length; c++) {
          final name = habitNames[c - 1];
          if (name.isEmpty) continue;
          final val = _parseCellBoolOrNum(row[c]?.value);
          if (val != null && val > 0) {
            habitLogs.add((habitName: name, dateKey: dk, value: val));
          }
        }
      }
    }

    final testAttempts = <TestAttempt>[];
    final mockSheet = excel.tables['SSC & Mocks'];
    if (mockSheet != null && mockSheet.rows.length > 1) {
      for (var r = 1; r < mockSheet.rows.length; r++) {
        final row = mockSheet.rows[r];
        final dk = _cellStr(row.elementAtOrNull(0)?.value).trim();
        if (!_isValidDateKey(dk)) {
          skipped++;
          continue;
        }
        final total = _cellDouble(row.elementAtOrNull(3)?.value) ?? 0;
        final max = _cellDouble(row.elementAtOrNull(4)?.value) ?? 200;
        final acc = _cellDouble(row.elementAtOrNull(6)?.value) ?? 0;
        final pct = _cellDouble(row.elementAtOrNull(7)?.value);
        final leak = _cellStr(row.elementAtOrNull(8)?.value).trim();
        testAttempts.add(
          TestAttempt(
            id: 'wb_${dk}_$r',
            dateKey: dk,
            platformName: _cellStr(row.elementAtOrNull(1)?.value).trim(),
            examTier: _cellStr(row.elementAtOrNull(2)?.value).trim(),
            total: total,
            maxScore: max <= 0 ? 200 : max,
            scorePercent: max > 0 ? (total / max) * 100 : 0,
            accuracyPercent: acc,
            percentile: pct,
            topLeak: leak.isEmpty ? null : leak,
          ),
        );
      }
    }

    final workouts = <({
      String dateKey,
      String splitKey,
      int durationMinutes,
      int? energy,
      String? notes,
    })>[];
    final gymSheet = excel.tables['Gym & Body'];
    if (gymSheet != null && gymSheet.rows.length > 1) {
      for (var r = 1; r < gymSheet.rows.length; r++) {
        final row = gymSheet.rows[r];
        final dk = _cellStr(row.elementAtOrNull(0)?.value).trim();
        if (!_isValidDateKey(dk)) {
          skipped++;
          continue;
        }
        final split = _cellStr(row.elementAtOrNull(1)?.value).trim();
        final dur = _cellDouble(row.elementAtOrNull(2)?.value)?.round() ?? 60;
        final energy = _cellDouble(row.elementAtOrNull(3)?.value)?.round();
        final notes = _cellStr(row.elementAtOrNull(4)?.value).trim();
        workouts.add((
          dateKey: dk,
          splitKey: split.isEmpty ? 'Workout' : split,
          durationMinutes: dur,
          energy: energy,
          notes: notes.isEmpty ? null : notes,
        ));
      }
    }

    final nightSessions = <({
      String dateKey,
      String startHhMm,
      String endHhMm,
      int breakMinutes,
      bool dnd,
      int pomodoros,
      String? note,
    })>[];
    final nightSheet = excel.tables['Night Study'];
    if (nightSheet != null && nightSheet.rows.length > 1) {
      for (var r = 1; r < nightSheet.rows.length; r++) {
        final row = nightSheet.rows[r];
        final dk = _cellStr(row.elementAtOrNull(0)?.value).trim();
        final start = _cellStr(row.elementAtOrNull(1)?.value).trim();
        final end = _cellStr(row.elementAtOrNull(2)?.value).trim();
        if (!_isValidDateKey(dk)) {
          skipped++;
          continue;
        }
        try {
          SessionMath.parseTimeOfDay(start);
          SessionMath.parseTimeOfDay(end);
        } on FormatException {
          skipped++;
          continue;
        }
        final brk = _cellDouble(row.elementAtOrNull(3)?.value)?.round() ?? 0;
        final dnd = _cellStr(row.elementAtOrNull(5)?.value).toLowerCase() == 'true';
        final pom = _cellDouble(row.elementAtOrNull(6)?.value)?.round() ?? 0;
        final note = _cellStr(row.elementAtOrNull(7)?.value).trim();
        nightSessions.add((
          dateKey: dk,
          startHhMm: start,
          endHhMm: end,
          breakMinutes: brk,
          dnd: dnd,
          pomodoros: pom,
          note: note.isEmpty ? null : note,
        ));
      }
    }

    return ParsedWorkbookData(
      habitLogs: habitLogs,
      testAttempts: testAttempts,
      workouts: workouts,
      nightSessions: nightSessions,
      skippedRows: skipped,
    );
  }

  static bool _isValidDateKey(String s) =>
      RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(s);

  static String _cellStr(CellValue? v) => switch (v) {
        null => '',
        TextCellValue(:final value) => value.text ?? '',
        IntCellValue(:final value) => value.toString(),
        DoubleCellValue(:final value) => value.toString(),
        BoolCellValue(:final value) => value.toString(),
        DateCellValue(:final year, :final month, :final day) =>
          '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        _ => v.toString(),
      };

  static double? _cellDouble(CellValue? v) => switch (v) {
        IntCellValue(:final value) => value.toDouble(),
        DoubleCellValue(:final value) => value,
        TextCellValue(:final value) => double.tryParse(value.text ?? ''),
        _ => null,
      };

  static double? _parseCellBoolOrNum(CellValue? v) {
    if (v is BoolCellValue) return v.value ? 1.0 : 0.0;
    final numVal = _cellDouble(v);
    if (numVal != null) return numVal;
    final s = _cellStr(v).trim().toLowerCase();
    if (s == 'true' || s == 'yes' || s == '✓' || s == 'x') return 1.0;
    return null;
  }
}
