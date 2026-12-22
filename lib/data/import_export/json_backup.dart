import 'dart:convert';

enum ImportMode {
  merge,
  replace,
  copy,
}

/// Full-fidelity JSON backup payload (Sections 11 & 17.3).
class BackupPayload {
  const BackupPayload({
    required this.app,
    required this.schemaVersion,
    required this.exportedAt,
    required this.settings,
    required this.categories,
    required this.habits,
    required this.logs,
    this.subjects = const [],
    this.chapters = const [],
    this.timeSessions = const [],
    this.testAttempts = const [],
    this.errorNotes = const [],
    this.exercises = const [],
    this.workoutSessions = const [],
    this.setEntries = const [],
    this.examGoals = const [],
    this.examPhases = const [],
    this.timeBlocks = const [],
    this.periodReviews = const [],
    this.habitTemplates = const [],
  });

  static const int currentSchemaVersion = 1;

  final String app;
  final int schemaVersion;
  final String exportedAt;
  final Map<String, dynamic>? settings;
  final List<Map<String, dynamic>> categories;
  final List<Map<String, dynamic>> habits;
  final List<Map<String, dynamic>> logs;
  final List<Map<String, dynamic>> subjects;
  final List<Map<String, dynamic>> chapters;
  final List<Map<String, dynamic>> timeSessions;
  final List<Map<String, dynamic>> testAttempts;
  final List<Map<String, dynamic>> errorNotes;
  final List<Map<String, dynamic>> exercises;
  final List<Map<String, dynamic>> workoutSessions;
  final List<Map<String, dynamic>> setEntries;
  final List<Map<String, dynamic>> examGoals;
  final List<Map<String, dynamic>> examPhases;
  final List<Map<String, dynamic>> timeBlocks;
  final List<Map<String, dynamic>> periodReviews;
  final List<Map<String, dynamic>> habitTemplates;

  Map<String, dynamic> toJson() => {
        'app': app,
        'schemaVersion': schemaVersion,
        'exportedAt': exportedAt,
        'settings': settings,
        'categories': categories,
        'habits': habits,
        'logs': logs,
        'subjects': subjects,
        'chapters': chapters,
        'timeSessions': timeSessions,
        'testAttempts': testAttempts,
        'errorNotes': errorNotes,
        'exercises': exercises,
        'workoutSessions': workoutSessions,
        'setEntries': setEntries,
        'examGoals': examGoals,
        'examPhases': examPhases,
        'timeBlocks': timeBlocks,
        'periodReviews': periodReviews,
        'habitTemplates': habitTemplates,
      };

  String encode() => const JsonEncoder.withIndent('  ').convert(toJson());

  /// Parses and migrates a JSON backup string. Throws [FormatException] on
  /// corrupt or invalid files; ignores unknown fields.
  static BackupPayload decode(String raw) {
    final dynamic decoded;
    try {
      decoded = jsonDecode(raw);
    } catch (e) {
      throw FormatException('Corrupt JSON backup: $e');
    }
    if (decoded is! Map) {
      throw const FormatException('Backup root must be a JSON object.');
    }

    var map = Map<String, dynamic>.from(decoded);
    final version = (map['schemaVersion'] as num?)?.toInt();
    if (version == null || version < 1) {
      throw const FormatException('Missing or invalid schemaVersion.');
    }
    if (version > currentSchemaVersion) {
      throw FormatException(
        'Backup schemaVersion ($version) is newer than supported ($currentSchemaVersion).',
      );
    }

    map = _migrateToCurrent(map, version);

    return BackupPayload(
      app: map['app'] as String? ?? 'habit_tracker',
      schemaVersion: currentSchemaVersion,
      exportedAt: map['exportedAt'] as String? ?? '',
      settings: map['settings'] is Map
          ? Map<String, dynamic>.from(map['settings'] as Map)
          : null,
      categories: _listOfMaps(map['categories']),
      habits: _listOfMaps(map['habits']),
      logs: _listOfMaps(map['logs']),
      subjects: _listOfMaps(map['subjects']),
      chapters: _listOfMaps(map['chapters']),
      timeSessions: _listOfMaps(map['timeSessions']),
      testAttempts: _listOfMaps(map['testAttempts']),
      errorNotes: _listOfMaps(map['errorNotes']),
      exercises: _listOfMaps(map['exercises']),
      workoutSessions: _listOfMaps(map['workoutSessions']),
      setEntries: _listOfMaps(map['setEntries']),
      examGoals: _listOfMaps(map['examGoals']),
      examPhases: _listOfMaps(map['examPhases']),
      timeBlocks: _listOfMaps(map['timeBlocks']),
      periodReviews: _listOfMaps(map['periodReviews']),
      habitTemplates: _listOfMaps(map['habitTemplates']),
    );
  }

  static Map<String, dynamic> _migrateToCurrent(
    Map<String, dynamic> map,
    int fromVersion,
  ) {
    // Future schema migrations step through versions here.
    return map;
  }

  static List<Map<String, dynamic>> _listOfMaps(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList(growable: false);
  }
}
