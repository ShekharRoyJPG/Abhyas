import 'dart:convert';
import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';

import '../../data/db/database.dart';
import '../../data/db/database_provider.dart';
import '../../data/repositories/category_repository.dart';
import '../../data/repositories/habit_repository.dart';
import '../../data/repositories/log_repository.dart';
import '../../data/repositories/planner_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../domain/engine/widget_snapshot_builder.dart';

const List<String> kAbhyasAndroidWidgetNames = [
  'AbhyasTodayRingWidget',
  'AbhyasTodayListWidget',
  'AbhyasStreakWeekWidget',
  'AbhyasHeatmapWidget',
  'AbhyasWeeklyBarsWidget',
  'AbhyasOneTapWidget',
  'AbhyasQuickAddWidget',
  'AbhyasTimerWidget',
  'AbhyasNextReminderWidget',
  'AbhyasGoalCountdownWidget',
];

const _kConfigKey = 'abhyas_widget_config';
const _kSnapshotKey = 'abhyas_widget_snapshot';

class WidgetSnapshotService {
  WidgetSnapshotService(this._db);

  final AppDatabase _db;

  Future<WidgetConfig> loadConfig() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return const WidgetConfig();
    }
    try {
      final raw = await HomeWidget.getWidgetData<String>(_kConfigKey);
      if (raw == null || raw.isEmpty) return const WidgetConfig();
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return WidgetConfig(
        streakWeekHabitId: map['streakWeekHabitId'] as String?,
        heatmapHabitId: map['heatmapHabitId'] as String?,
        oneTapHabitId: map['oneTapHabitId'] as String?,
        timerHabitId: map['timerHabitId'] as String?,
        goalTitle: map['goalTitle'] as String? ?? 'Exam Day',
        goalDateKey: map['goalDateKey'] as String? ?? '2027-05-15',
        transparentBackground: map['transparentBackground'] as bool? ?? false,
      );
    } catch (_) {
      return const WidgetConfig();
    }
  }

  Future<void> saveConfig(WidgetConfig config) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    await HomeWidget.saveWidgetData<String>(
      _kConfigKey,
      jsonEncode({
        'streakWeekHabitId': config.streakWeekHabitId,
        'heatmapHabitId': config.heatmapHabitId,
        'oneTapHabitId': config.oneTapHabitId,
        'timerHabitId': config.timerHabitId,
        'goalTitle': config.goalTitle,
        'goalDateKey': config.goalDateKey,
        'transparentBackground': config.transparentBackground,
      }),
    );
    await refreshAllWidgets();
  }

  Future<void> refreshAllWidgets() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    final settings = await SettingsRepository(_db).watchSettings().first;
    final habits = await HabitRepository(_db).watchActiveHabits().first;
    final categories = await CategoryRepository(_db).watchCategories().first;
    final logs = await LogRepository(_db).watchAllLogs().first;
    final examGoal = await PlannerRepository(_db).watchPrimaryExamGoal().first;
    final config = await loadConfig();

    final snapshot = WidgetSnapshotBuilder.build(
      now: DateTime.now(),
      settings: settings,
      habits: habits,
      categoriesById: {for (final c in categories) c.id: c},
      allLogs: logs,
      config: config,
      examName: examGoal?.examName,
      examDate: examGoal?.examDate,
    );
    await HomeWidget.saveWidgetData<String>(
      _kSnapshotKey,
      jsonEncode(snapshot),
    );
    for (final name in kAbhyasAndroidWidgetNames) {
      await HomeWidget.updateWidget(androidName: name);
    }
  }
}

final widgetSnapshotServiceProvider = Provider<WidgetSnapshotService>((ref) {
  return WidgetSnapshotService(ref.watch(appDatabaseProvider));
});
