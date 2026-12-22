import 'dart:convert';
import 'package:drift/drift.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/models/habit.dart';
import '../../domain/models/schedule_version.dart';
import '../../domain/models/streak_rule.dart';
import '../db/database.dart';

abstract final class DbMappers {
  static Category categoryFromRow(CategoryRow row) => Category(
        id: row.id,
        name: row.name,
        colorValue: row.colorValue,
        iconKey: row.iconKey,
        sortOrder: row.sortOrder,
        weight: row.weight,
      );

  static Habit habitFromRow(HabitRow row) {
    return Habit(
      id: row.id,
      name: row.name,
      description: row.description,
      iconKey: row.iconKey,
      colorValue: row.colorValue,
      categoryId: row.categoryId,
      tags: row.tags,
      trackingMode: row.trackingMode,
      goalDirection: row.goalDirection,
      targetValue: row.targetValue,
      unit: row.unit,
      quickIncrements: row.quickIncrements,
      scheduleVersions: _decodeList(
        row.scheduleVersionsJson,
        ScheduleVersion.fromJson,
      ),
      startDate: row.startDate,
      endDate: row.endDate,
      pausedFrom: row.pausedFrom,
      pausedUntil: row.pausedUntil,
      isArchived: row.isArchived,
      reminders: _decodeList(row.remindersJson, ReminderConfig.fromJson),
      streakRuleOverride: _decodeObject(
        row.streakRuleOverrideJson,
        StreakRule.fromJson,
      ),
      sortOrder: row.sortOrder,
      checklistItems: _decodeList(
        row.checklistItemsJson,
        ChecklistItemDef.fromJson,
      ),
      choiceOptions: _decodeList(
        row.choiceOptionsJson,
        ChoiceOptionDef.fromJson,
      ),
      ratingScale: row.ratingScale,
      measurementRange: _decodeObject(
        row.measurementRangeJson,
        MeasurementRange.fromJson,
      ),
      monthlyGoalDays: row.monthlyGoalDays,
      minimumVersion: _decodeObject(
        row.minimumVersionJson,
        MinimumVersion.fromJson,
      ),
      cue: row.cue,
      followOnHabitId: row.followOnHabitId,
      linkedSources: _decodeStringList(row.linkedSourcesJson),
    );
  }

  static HabitsCompanion habitToCompanion(
    Habit habit, {
    required int updatedAt,
    required String deviceId,
  }) {
    return HabitsCompanion(
      id: Value(habit.id),
      updatedAt: Value(updatedAt),
      deviceId: Value(deviceId),
      isDirty: const Value(true),
      name: Value(habit.name),
      description: Value(habit.description),
      iconKey: Value(habit.iconKey),
      colorValue: Value(habit.colorValue),
      categoryId: Value(habit.categoryId),
      tags: Value(habit.tags),
      trackingMode: Value(habit.trackingMode),
      goalDirection: Value(habit.goalDirection),
      targetValue: Value(habit.targetValue),
      unit: Value(habit.unit),
      quickIncrements: Value(habit.quickIncrements),
      scheduleVersionsJson: Value(
        jsonEncode([for (final v in habit.scheduleVersions) v.toJson()]),
      ),
      startDate: Value(habit.startDate),
      endDate: Value(habit.endDate),
      pausedFrom: Value(habit.pausedFrom),
      pausedUntil: Value(habit.pausedUntil),
      isArchived: Value(habit.isArchived),
      remindersJson: Value(
        jsonEncode([for (final r in habit.reminders) r.toJson()]),
      ),
      streakRuleOverrideJson: Value(
        habit.streakRuleOverride == null
            ? null
            : jsonEncode(habit.streakRuleOverride!.toJson()),
      ),
      sortOrder: Value(habit.sortOrder),
      checklistItemsJson: Value(
        habit.checklistItems.isEmpty
            ? null
            : jsonEncode([for (final c in habit.checklistItems) c.toJson()]),
      ),
      choiceOptionsJson: Value(
        habit.choiceOptions.isEmpty
            ? null
            : jsonEncode([for (final c in habit.choiceOptions) c.toJson()]),
      ),
      ratingScale: Value(habit.ratingScale),
      measurementRangeJson: Value(
        habit.measurementRange == null
            ? null
            : jsonEncode(habit.measurementRange!.toJson()),
      ),
      monthlyGoalDays: Value(habit.monthlyGoalDays),
      minimumVersionJson: Value(
        habit.minimumVersion == null
            ? null
            : jsonEncode(habit.minimumVersion!.toJson()),
      ),
      cue: Value(habit.cue),
      followOnHabitId: Value(habit.followOnHabitId),
      linkedSourcesJson: Value(
        habit.linkedSources.isEmpty ? null : jsonEncode(habit.linkedSources),
      ),
    );
  }

  static HabitLog logFromRow(HabitLogRow row) {
    final checklist = <String, bool>{};
    if (row.checklistStateJson != null && row.checklistStateJson!.isNotEmpty) {
      final decoded = jsonDecode(row.checklistStateJson!);
      if (decoded is Map) {
        for (final entry in decoded.entries) {
          checklist[entry.key.toString()] = entry.value == true;
        }
      }
    }
    return HabitLog(
      id: row.id,
      habitId: row.habitId,
      dateKey: row.dateKey,
      value: row.value,
      status: row.status,
      targetSnapshot: row.targetSnapshot,
      directionSnapshot: row.directionSnapshot,
      note: row.note,
      mood: row.mood,
      completedAt: row.completedAt,
      updatedAt: row.updatedAt,
      checklistState: checklist,
      choiceKey: row.choiceKey,
      textValue: row.textValue,
      rating: row.rating,
    );
  }

  static AppSettings settingsFromRow(AppSettingsRow row) {
    return AppSettings(
      themeMode: row.themeMode,
      accentColor: row.accentColor,
      primaryColor: row.primaryColor,
      backgroundColorOverride: row.backgroundColorOverride,
      fontFamilyKey: row.fontFamilyKey,
      textScale: row.textScale,
      cardStyle: row.cardStyle,
      cornerRadius: row.cornerRadius,
      defaultViewMode: row.defaultViewMode,
      groupBy: row.groupBy,
      weekStartsOn: row.weekStartsOn,
      dayRolloverHour: row.dayRolloverHour,
      backfillWindowDays: row.backfillWindowDays,
      haptics: row.haptics,
      reduceMotion: row.reduceMotion,
      streakRule: StreakRule(
        allowedRestDaysPerWeek: row.allowedRestDaysPerWeek,
        freezeEarnEveryNCompletions: row.freezeEarnEveryNCompletions,
        freezeMaxBalance: row.freezeMaxBalance,
        autoPromptFreeze: row.autoPromptFreeze,
      ),
      perfectDayThreshold: row.perfectDayThreshold,
      partialCreditScoring: row.partialCreditScoring,
      quietHoursStart: row.quietHoursStart,
      quietHoursEnd: row.quietHoursEnd,
      eveningNudgeTime: row.eveningNudgeTime,
      weeklyReviewDay: row.weeklyReviewDay,
      weeklyReviewTime: row.weeklyReviewTime,
      defaultSnoozeMinutes: row.defaultSnoozeMinutes,
      closeToTray: row.closeToTray,
      launchAtStartup: row.launchAtStartup,
      pointsAndBadgesEnabled: row.pointsAndBadgesEnabled,
      dashboardLayout: _decodeDashboardLayout(row.dashboardLayoutJson),
    );
  }

  static List<String> _decodeDashboardLayout(String raw) {
    final list = _decodeStringList(raw);
    return list.isEmpty ? AppSettings.defaultDashboardLayout : list;
  }

  static List<T> _decodeList<T>(
    String? raw,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    return decoded
        .whereType<Map>()
        .map((e) => fromJson(Map<String, dynamic>.from(e)))
        .toList(growable: false);
  }

  static T? _decodeObject<T>(
    String? raw,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw);
    if (decoded is! Map) return null;
    return fromJson(Map<String, dynamic>.from(decoded));
  }

  static List<String> _decodeStringList(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    return decoded.map((e) => e.toString()).toList(growable: false);
  }
}
