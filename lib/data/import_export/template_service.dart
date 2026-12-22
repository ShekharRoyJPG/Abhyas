import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:uuid/uuid.dart';

import '../../core/utils/date_keys.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/habit.dart';
import '../../domain/models/schedule_version.dart';
import '../../domain/templates/starter_pack.dart';
import '../db/database.dart';
import '../repositories/category_repository.dart';
import '../repositories/habit_repository.dart';
import '../repositories/planner_repository.dart';
import '../repositories/settings_repository.dart';
import '../repositories/study_repository.dart';
import '../repositories/workout_repository.dart';

class TemplateService {
  TemplateService(this._db);

  final AppDatabase _db;

  static List<StarterPack> parsePacksJson(String raw) {
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['packs'] as List? ?? const [];
    return list
        .whereType<Map>()
        .map((e) => StarterPack.fromJson(Map<String, dynamic>.from(e)))
        .toList(growable: false);
  }

  Future<List<StarterPack>> loadBundledPacks() async {
    final raw = await rootBundle.loadString('assets/templates/starter_packs.json');
    return parsePacksJson(raw);
  }

  /// Installs [pack] (filtered by [selectedHabitIndices]) into the local DB.
  Future<void> applyPack(
    StarterPack pack, {
    Set<int>? selectedHabitIndices,
    int rolloverHour = 4,
  }) async {
    const uuid = Uuid();
    final todayKey = DateKeys.todayKey(DateTime.now(), rolloverHour);

    final catRepo = CategoryRepository(_db);
    final habitRepo = HabitRepository(_db);
    final studyRepo = StudyRepository(_db);
    final workoutRepo = WorkoutRepository(_db);
    final plannerRepo = PlannerRepository(_db);

    final pillarIds = <String, String>{};
    for (var i = 0; i < pack.pillars.length; i++) {
      final p = pack.pillars[i];
      final id = uuid.v4();
      pillarIds[p['key'] as String] = id;
      await catRepo.upsertCategory(
        Category(
          id: id,
          name: p['name'] as String,
          colorValue: (p['colorValue'] as num).toInt(),
          iconKey: p['iconKey'] as String? ?? 'target',
          sortOrder: i.toDouble(),
          weight: (p['weight'] as num?)?.toDouble() ?? 1.0,
        ),
      );
    }

    for (var i = 0; i < pack.habits.length; i++) {
      if (selectedHabitIndices != null && !selectedHabitIndices.contains(i)) {
        continue;
      }
      final h = pack.habits[i];
      await habitRepo.upsertHabit(
        Habit(
          id: uuid.v4(),
          name: h.name,
          iconKey: h.iconKey,
          colorValue: h.colorValue,
          categoryId: h.pillarKey != null ? pillarIds[h.pillarKey!] : null,
          trackingMode: h.mode,
          goalDirection: h.mode == TrackingMode.limit
              ? GoalDirection.atMost
              : GoalDirection.atLeast,
          targetValue: h.target,
          unit: h.unit,
          quickIncrements: h.quickIncrements,
          monthlyGoalDays: h.monthlyGoalDays,
          checklistItems: [
            for (var c = 0; c < h.checklist.length; c++)
              ChecklistItemDef(id: 'item_$c', label: h.checklist[c]),
          ],
          scheduleVersions: [
            ScheduleVersion(
              effectiveFrom: todayKey,
              kind: h.scheduleKind,
              timesPerWeek: h.timesPerWeek,
            ),
          ],
          startDate: todayKey,
          sortOrder: i.toDouble(),
        ),
      );
    }

    for (var i = 0; i < pack.subjects.length; i++) {
      final s = pack.subjects[i];
      await studyRepo.upsertSubject(
        id: uuid.v4(),
        name: s['name'] as String,
        colorValue: (s['colorValue'] as num).toInt(),
        annualHourGoal: (s['annualHourGoal'] as num?)?.toDouble() ?? 0,
        monthlyHourGoal: (s['monthlyHourGoal'] as num?)?.toDouble() ?? 0,
        sortOrder: i.toDouble(),
      );
    }

    for (var i = 0; i < pack.exercises.length; i++) {
      final ex = pack.exercises[i];
      await workoutRepo.upsertExercise(
        id: uuid.v4(),
        name: ex['name'] as String,
        startKg: (ex['startKg'] as num).toDouble(),
        goal1Rm: (ex['goal1Rm'] as num).toDouble(),
        sortOrder: i.toDouble(),
      );
    }

    for (var i = 0; i < pack.timeBlocks.length; i++) {
      final tb = pack.timeBlocks[i];
      await plannerRepo.upsertTimeBlock(
        id: uuid.v4(),
        startMinutes: (tb['startMinutes'] as num).toInt(),
        endMinutes: (tb['endMinutes'] as num).toInt(),
        title: tb['title'] as String,
        ruleText: tb['ruleText'] as String?,
        sortOrder: i.toDouble(),
      );
    }

    if (pack.examGoal != null) {
      await plannerRepo.upsertExamGoal(
        id: 'primary-exam',
        examName: pack.examGoal!['examName'] as String,
        examDate: pack.examGoal!['examDate'] as String,
        dailyStudyHoursGoal:
            (pack.examGoal!['dailyStudyHoursGoal'] as num?)?.toDouble() ?? 8.0,
        nightStudyHoursGoal:
            (pack.examGoal!['nightStudyHoursGoal'] as num?)?.toDouble() ?? 3.5,
      );
    }

    if (pack.suggestedRolloverHour != null) {
      await SettingsRepository(_db)
          .updateSettings(dayRolloverHour: pack.suggestedRolloverHour);
    }
  }
}
