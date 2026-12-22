import '../../core/utils/date_keys.dart';
import 'enums.dart';
import 'schedule_version.dart';
import 'streak_rule.dart';

/// Category / Pillar model (Sections 5 & 17.3).
class Category {
  const Category({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.iconKey,
    this.sortOrder = 0,
    this.weight = 1.0,
  });

  final String id;
  final String name;
  final int colorValue;
  final String iconKey;
  final double sortOrder;
  final double weight;
}

/// Checklist item definition for [TrackingMode.checklist].
class ChecklistItemDef {
  const ChecklistItemDef({required this.id, required this.label});

  final String id;
  final String label;

  Map<String, dynamic> toJson() => {'id': id, 'label': label};

  factory ChecklistItemDef.fromJson(Map<String, dynamic> json) =>
      ChecklistItemDef(
        id: json['id'] as String? ?? '',
        label: json['label'] as String? ?? '',
      );
}

/// Choice option for [TrackingMode.choice].
class ChoiceOptionDef {
  const ChoiceOptionDef({required this.key, required this.label});

  final String key;
  final String label;

  Map<String, dynamic> toJson() => {'key': key, 'label': label};

  factory ChoiceOptionDef.fromJson(Map<String, dynamic> json) => ChoiceOptionDef(
        key: json['key'] as String? ?? '',
        label: json['label'] as String? ?? '',
      );
}

/// Optional target range for [TrackingMode.measurement].
class MeasurementRange {
  const MeasurementRange({this.min, this.max});

  final double? min;
  final double? max;

  bool contains(double value) {
    if (min != null && value < min!) return false;
    if (max != null && value > max!) return false;
    return true;
  }

  Map<String, dynamic> toJson() => {'min': min, 'max': max};

  factory MeasurementRange.fromJson(Map<String, dynamic> json) =>
      MeasurementRange(
        min: (json['min'] as num?)?.toDouble(),
        max: (json['max'] as num?)?.toDouble(),
      );
}

/// Pure-Dart Habit domain model (Sections 5, 17.2, 17.3, 17.10).
class Habit {
  const Habit({
    required this.id,
    required this.name,
    this.description,
    required this.iconKey,
    required this.colorValue,
    this.categoryId,
    this.tags = const [],
    this.trackingMode = TrackingMode.checkbox,
    this.goalDirection = GoalDirection.atLeast,
    this.targetValue = 1.0,
    this.unit,
    this.quickIncrements = const [1.0],
    this.scheduleVersions = const [],
    required this.startDate,
    this.endDate,
    this.pausedFrom,
    this.pausedUntil,
    this.isArchived = false,
    this.reminders = const [],
    this.streakRuleOverride,
    this.sortOrder = 0.0,
    this.checklistItems = const [],
    this.choiceOptions = const [],
    this.ratingScale = 5,
    this.measurementRange,
    this.monthlyGoalDays,
    this.minimumVersion,
    this.cue,
    this.followOnHabitId,
    this.linkedSources = const [],
  });

  final String id;
  final String name;
  final String? description;
  final String iconKey;
  final int colorValue;
  final String? categoryId;
  final List<String> tags;
  final TrackingMode trackingMode;
  final GoalDirection goalDirection;
  final double targetValue;
  final String? unit;
  final List<double> quickIncrements;
  final List<ScheduleVersion> scheduleVersions;
  final String startDate;
  final String? endDate;
  final String? pausedFrom;
  final String? pausedUntil;
  final bool isArchived;
  final List<ReminderConfig> reminders;
  final StreakRule? streakRuleOverride;
  final double sortOrder;
  final List<ChecklistItemDef> checklistItems;
  final List<ChoiceOptionDef> choiceOptions;
  final int ratingScale;
  final MeasurementRange? measurementRange;
  final int? monthlyGoalDays;
  final MinimumVersion? minimumVersion;
  final String? cue;
  final String? followOnHabitId;
  final List<String> linkedSources;

  bool get allowsDoubts => tags.contains('doubts');
}

/// Pure-Dart HabitLog domain model (Sections 5 & 17.3).
class HabitLog {
  const HabitLog({
    required this.id,
    required this.habitId,
    required this.dateKey,
    this.value = 0.0,
    this.status = LogStatus.normal,
    required this.targetSnapshot,
    this.directionSnapshot = GoalDirection.atLeast,
    this.note,
    this.mood,
    this.completedAt,
    this.updatedAt = 0,
    this.checklistState = const {},
    this.choiceKey,
    this.textValue,
    this.rating,
  });

  final String id;
  final String habitId;
  final String dateKey;
  final double value;
  final LogStatus status;
  final double targetSnapshot;
  final GoalDirection directionSnapshot;
  final String? note;
  final int? mood;
  final int? completedAt;
  final int updatedAt;
  final Map<String, bool> checklistState;
  final String? choiceKey;
  final String? textValue;
  final int? rating;

  HabitLog copyWith({
    LogStatus? status,
    double? value,
    String? note,
  }) {
    return HabitLog(
      id: id,
      habitId: habitId,
      dateKey: dateKey,
      value: value ?? this.value,
      status: status ?? this.status,
      targetSnapshot: targetSnapshot,
      directionSnapshot: directionSnapshot,
      note: note ?? this.note,
      mood: mood,
      completedAt: completedAt,
      updatedAt: updatedAt,
      checklistState: checklistState,
      choiceKey: choiceKey,
      textValue: textValue,
      rating: rating,
    );
  }

  /// Returns true when the log was written or edited on a different logical
  /// day than [dateKey] (backdated / edited indicator).
  bool isBackdatedOrEdited({int rolloverHour = 4}) {
    if (updatedAt <= 0) return false;
    final updatedDay = DateKeys.todayKey(
      DateTime.fromMillisecondsSinceEpoch(updatedAt),
      rolloverHour,
    );
    return updatedDay != dateKey;
  }
}
