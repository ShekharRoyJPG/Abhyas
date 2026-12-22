import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../data/db/database.dart';
import '../../data/repositories/doubt_and_mock_alert_repository.dart';
import '../../data/repositories/habit_repository.dart';
import '../../data/repositories/log_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../domain/models/enums.dart';
import '../../features/widgets/widget_snapshot_service.dart';

/// Top-level background entry point for Done / Skip / Snooze when app is killed.
@pragma('vm:entry-point')
Future<void> notificationTapBackground(NotificationResponse response) async {
  await handleNotificationActionResponse(response);
}

/// Handles Done, Skip, and Snooze notification action buttons.
Future<void> handleNotificationActionResponse(
  NotificationResponse response, {
  AppDatabase? existingDb,
}) async {
  WidgetsFlutterBinding.ensureInitialized();
  final payload = response.payload;
  final actionId = response.actionId;
  if (payload == null || actionId == null || actionId.isEmpty) return;

  final plugin = FlutterLocalNotificationsPlugin();
  if (existingDb == null) {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    await plugin.initialize(
      settings: const InitializationSettings(android: androidSettings),
    );
  }

  if (response.id != null) {
    await plugin.cancel(id: response.id!);
  }

  final parts = payload.split(':');
  if (parts.isEmpty) return;
  final kind = parts[0];

  final ownsDb = existingDb == null;
  final db = existingDb ?? AppDatabase();
  try {
    final settings = await SettingsRepository(db).watchSettings().first;

    if (actionId == 'snooze') {
      tz.initializeTimeZones();
      try {
        final info = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(info.identifier));
      } catch (_) {}

      final snoozeMinutes =
          kind == 'test' ? 1 : settings.defaultSnoozeMinutes.clamp(1, 60);
      final snoozeAt =
          tz.TZDateTime.now(tz.local).add(Duration(minutes: snoozeMinutes));
      final title = kind == 'habit' && parts.length >= 2
          ? ((await HabitRepository(db).watchActiveHabits().first)
                  .where((h) => h.id == parts[1])
                  .firstOrNull
                  ?.name ??
              'Abhyas Reminder')
          : 'Abhyas Snoozed Reminder';

      await plugin.zonedSchedule(
        id: (response.id ?? 800000) + 1,
        title: title,
        body: 'Snoozed for $snoozeMinutes min',
        scheduledDate: snoozeAt,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'habit_reminders_v4',
            'Habit Reminders',
            importance: Importance.max,
            priority: Priority.max,
            playSound: true,
            enableVibration: true,
            actions: [
              AndroidNotificationAction('done', 'Done'),
              AndroidNotificationAction('skip', 'Skip'),
              AndroidNotificationAction('snooze', 'Snooze'),
            ],
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.alarmClock,
        payload: payload,
      );
      return;
    }

    if (kind == 'habit' && parts.length >= 3) {
      final habitId = parts[1];
      final dateKey = parts[2];
      final habits = await HabitRepository(db).watchActiveHabits().first;
      final habit = habits.where((h) => h.id == habitId).firstOrNull;
      if (habit == null) return;

      final logRepo = LogRepository(db);
      if (actionId == 'done') {
        final existingLogs = await logRepo.watchLogsForHabit(habit.id).first;
        final existing =
            existingLogs.where((l) => l.dateKey == dateKey).firstOrNull;
        final double nextValue;
        if (habit.trackingMode == TrackingMode.count ||
            habit.trackingMode == TrackingMode.measurement) {
          final step = habit.quickIncrements.isNotEmpty
              ? habit.quickIncrements.first
              : 1.0;
          nextValue = (existing?.value ?? 0.0) + step;
        } else {
          nextValue = habit.targetValue;
        }
        await logRepo.upsertLog(
          habit: habit,
          dateKey: dateKey,
          value: nextValue,
          status: LogStatus.normal,
        );
        await WidgetSnapshotService(db).refreshAllWidgets();
      } else if (actionId == 'skip') {
        await logRepo.upsertLog(
          habit: habit,
          dateKey: dateKey,
          value: 0.0,
          status: LogStatus.skipped,
        );
        await WidgetSnapshotService(db).refreshAllWidgets();
      }
    } else if (kind == 'doubt' && parts.length >= 2 && actionId == 'done') {
      await DoubtAndMockAlertRepository(db).setDoubtSolved(parts[1], true);
    } else if (kind == 'mock' && parts.length >= 2 && actionId == 'done') {
      await DoubtAndMockAlertRepository(db)
          .setMockAlertCompleted(parts[1], true);
    }
  } finally {
    if (ownsDb) {
      await db.close();
    }
  }
}
