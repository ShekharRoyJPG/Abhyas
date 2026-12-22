import 'package:flutter/widgets.dart';

import '../../core/utils/date_keys.dart';
import '../../data/db/database.dart';
import '../../data/repositories/habit_repository.dart';
import '../../data/repositories/log_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../domain/engine/schedule_engine.dart';
import '../../domain/models/enums.dart';
import 'widget_snapshot_service.dart';

/// Background interactivity callback for Android home-screen widget taps.
@pragma('vm:entry-point')
Future<void> widgetBackgroundCallback(Uri? uri) async {
  if (uri == null) return;
  WidgetsFlutterBinding.ensureInitialized();

  final action = uri.queryParameters['action'];
  final habitId = uri.queryParameters['habitId'];
  if (action == null || habitId == null || habitId.isEmpty) return;

  final db = AppDatabase();
  try {
    final settings = await SettingsRepository(db).watchSettings().first;
    final todayKey = DateKeys.todayKey(DateTime.now(), settings.dayRolloverHour);
    final habits = await HabitRepository(db).watchActiveHabits().first;
    final habit = habits.where((h) => h.id == habitId).firstOrNull;
    if (habit == null) return;

    final logRepo = LogRepository(db);
    final existingLogs = await logRepo.watchLogsForHabit(habit.id).first;
    final existing = existingLogs.where((l) => l.dateKey == todayKey).firstOrNull;

    if (action == 'toggle') {
      final isDone = existing != null &&
          ScheduleEngine.isLogComplete(habit, existing);
      await logRepo.upsertLog(
        habit: habit,
        dateKey: todayKey,
        value: isDone ? 0.0 : habit.targetValue,
        status: LogStatus.normal,
      );
    } else if (action == 'complete') {
      await logRepo.upsertLog(
        habit: habit,
        dateKey: todayKey,
        value: habit.targetValue,
        status: LogStatus.normal,
      );
    } else if (action == 'increment') {
      final nextVal = (existing?.value ?? 0.0) + 1.0;
      await logRepo.upsertLog(
        habit: habit,
        dateKey: todayKey,
        value: nextVal,
        status: LogStatus.normal,
      );
    }

    await WidgetSnapshotService(db).refreshAllWidgets();
  } finally {
    await db.close();
  }
}
