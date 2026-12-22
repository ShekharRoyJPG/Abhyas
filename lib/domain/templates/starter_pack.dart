import '../models/enums.dart';

class StarterHabitDef {
  const StarterHabitDef({
    required this.name,
    this.pillarKey,
    this.iconKey = 'check',
    this.colorValue = 0xFF4F46E5,
    this.mode = TrackingMode.checkbox,
    this.target = 1.0,
    this.unit,
    this.monthlyGoalDays,
    this.quickIncrements = const [1.0],
    this.checklist = const [],
    this.scheduleKind = ScheduleKind.daily,
    this.timesPerWeek = 3,
  });

  final String name;
  final String? pillarKey;
  final String iconKey;
  final int colorValue;
  final TrackingMode mode;
  final double target;
  final String? unit;
  final int? monthlyGoalDays;
  final List<double> quickIncrements;
  final List<String> checklist;
  final ScheduleKind scheduleKind;
  final int timesPerWeek;

  factory StarterHabitDef.fromJson(Map<String, dynamic> json) {
    final modeName = json['mode'] as String? ?? 'checkbox';
    final schedName = json['scheduleKind'] as String? ?? 'daily';
    return StarterHabitDef(
      name: json['name'] as String? ?? '',
      pillarKey: json['pillarKey'] as String?,
      iconKey: json['iconKey'] as String? ?? 'check',
      colorValue: (json['colorValue'] as num?)?.toInt() ?? 0xFF4F46E5,
      mode: TrackingMode.values.firstWhere(
        (e) => e.name == modeName,
        orElse: () => TrackingMode.checkbox,
      ),
      target: (json['target'] as num?)?.toDouble() ?? 1.0,
      unit: json['unit'] as String?,
      monthlyGoalDays: (json['monthlyGoalDays'] as num?)?.toInt(),
      quickIncrements: (json['quickIncrements'] as List?)
              ?.whereType<num>()
              .map((e) => e.toDouble())
              .toList() ??
          const [1.0],
      checklist: (json['checklist'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      scheduleKind: ScheduleKind.values.firstWhere(
        (e) => e.name == schedName,
        orElse: () => ScheduleKind.daily,
      ),
      timesPerWeek: (json['timesPerWeek'] as num?)?.toInt() ?? 3,
    );
  }
}

class StarterPack {
  const StarterPack({
    required this.id,
    required this.name,
    required this.description,
    this.suggestedRolloverHour,
    this.examGoal,
    this.pillars = const [],
    this.habits = const [],
    this.subjects = const [],
    this.exercises = const [],
    this.timeBlocks = const [],
  });

  final String id;
  final String name;
  final String description;
  final int? suggestedRolloverHour;
  final Map<String, dynamic>? examGoal;
  final List<Map<String, dynamic>> pillars;
  final List<StarterHabitDef> habits;
  final List<Map<String, dynamic>> subjects;
  final List<Map<String, dynamic>> exercises;
  final List<Map<String, dynamic>> timeBlocks;

  factory StarterPack.fromJson(Map<String, dynamic> json) {
    return StarterPack(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      suggestedRolloverHour: (json['suggestedRolloverHour'] as num?)?.toInt(),
      examGoal: json['examGoal'] is Map
          ? Map<String, dynamic>.from(json['examGoal'] as Map)
          : null,
      pillars: (json['pillars'] as List?)
              ?.whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList() ??
          const [],
      habits: (json['habits'] as List?)
              ?.whereType<Map>()
              .map((e) => StarterHabitDef.fromJson(Map<String, dynamic>.from(e)))
              .toList() ??
          const [],
      subjects: (json['subjects'] as List?)
              ?.whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList() ??
          const [],
      exercises: (json['exercises'] as List?)
              ?.whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList() ??
          const [],
      timeBlocks: (json['timeBlocks'] as List?)
              ?.whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList() ??
          const [],
    );
  }
}
