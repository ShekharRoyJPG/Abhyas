import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../core/logger.dart';
import '../../domain/engine/reminder_planner.dart';
import '../../domain/models/enums.dart';
import '../db/database.dart';
import '../db/database_provider.dart';
import '../repositories/doubt_and_mock_alert_repository.dart';
import '../repositories/habit_repository.dart';
import '../repositories/log_repository.dart';
import '../repositories/settings_repository.dart';
import 'notification_action_handler.dart';

/// Platform notification service supporting Android OS scheduling and
/// Windows in-process scheduling + toast notifications.
class NotificationService {
  NotificationService([this._db]);

  final AppDatabase? _db;
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final Map<int, Timer> _inProcessTimers = {};
  final StreamController<String> _tapController =
      StreamController<String>.broadcast();
  bool _initialized = false;
  String? _alarmSoundUri;

  Stream<String> get onNotificationTap => _tapController.stream;

  static const String _reminderChannelId = 'habit_reminders_v4';
  static const String _alarmChannelId = 'abhyas_alarms_v3';

  Future<void> initialize() async {
    if (_initialized) return;
    if (Platform.environment.containsKey('FLUTTER_TEST')) {
      _initialized = true;
      return;
    }
    tz.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (e) {
      AppLogger.warn('Using default timezone fallback', error: e);
    }

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const windowsSettings = WindowsInitializationSettings(
      appName: 'Abhyas',
      appUserModelId: 'com.shekhar.abhyas',
      guid: '8d73d3d4-9b7a-4b4e-8f1c-4d2e8b9a1001',
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      windows: windowsSettings,
    );

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (response) async {
        final actionId = response.actionId;
        if (actionId != null && actionId.isNotEmpty) {
          await handleNotificationActionResponse(
            response,
            existingDb: _db,
          );
        } else if (response.payload != null && response.payload!.isNotEmpty) {
          _tapController.add(response.payload!);
        }
      },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );

    if (defaultTargetPlatform == TargetPlatform.android) {
      try {
        const ch = MethodChannel('com.shekhar.abhyas/reminder_platform');
        final sounds = await ch.invokeMapMethod<String, String>('getDefaultSounds');
        final alarm = sounds?['alarm'];
        _alarmSoundUri = (alarm != null && alarm.isNotEmpty) ? alarm : null;
      } catch (_) {}

      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      for (final oldId in const [
        'habit_reminders',
        'habit_reminders_v2',
        'habit_reminders_v3',
        'abhyas_alarms',
        'abhyas_alarms_v2',
      ]) {
        await android?.deleteNotificationChannel(channelId: oldId);
      }
      await android?.createNotificationChannel(
        const AndroidNotificationChannel(
          _reminderChannelId,
          'Habit Reminders',
          description: 'Smart habit and time-block reminders',
          importance: Importance.max,
          playSound: true,
          enableVibration: true,
        ),
      );
      await android?.createNotificationChannel(
        AndroidNotificationChannel(
          _alarmChannelId,
          'Abhyas Loud Alarms',
          description: 'Loud alarm-style habit and mock test alerts',
          importance: Importance.max,
          playSound: true,
          sound: _alarmSoundUri != null
              ? UriAndroidNotificationSound(_alarmSoundUri!)
              : null,
          audioAttributesUsage: AudioAttributesUsage.alarm,
          enableVibration: true,
          vibrationPattern: Int64List.fromList([0, 800, 400, 800, 400, 800]),
        ),
      );
    }
    _initialized = true;
  }

  Future<String?> getInitialNotificationPayload() async {
    if (Platform.environment.containsKey('FLUTTER_TEST')) return null;
    if (!_initialized) await initialize();
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details?.didNotificationLaunchApp ?? false) {
      final resp = details?.notificationResponse;
      if (resp?.actionId == null || resp!.actionId!.isEmpty) {
        return resp?.payload;
      }
    }
    return null;
  }

  Future<void> requestPermissionIfNeeded() async {
    if (!_initialized) await initialize();
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await android?.requestNotificationsPermission();
    }
  }

  Future<void> requestExactAlarmsIfNeeded() async {
    if (!_initialized) await initialize();
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final canExact = await android?.canScheduleExactNotifications() ?? true;
      if (!canExact) {
        await android?.requestExactAlarmsPermission();
      }
    }
  }

  Future<void> showTestNotification() async {
    if (!_initialized) await initialize();
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        _reminderChannelId,
        'Habit Reminders',
        channelDescription: 'Smart habit and time-block reminders',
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
      windows: WindowsNotificationDetails(),
    );
    await _plugin.show(
      id: 999999,
      title: 'Abhyas Reminder Test',
      body: 'Notifications are working on this device.',
      notificationDetails: details,
    );
  }

  Future<void> scheduleTestNotificationIn5s() async {
    if (!_initialized) await initialize();
    final target = DateTime.now().add(const Duration(seconds: 5));
    await scheduleItem(
      PlannedNotification(
        id: 999998,
        title: 'Abhyas 5-Second Test',
        body: 'Scheduled reminder delivery is working.',
        scheduledAt: target,
        payload: 'test:5s',
      ),
    );
  }

  /// Schedules a quick 5s or 10s reliability test through the exact same
  /// scheduling path real habit reminders use.
  Future<({int notificationId, DateTime scheduledAt})>
      scheduleTestReminderInSeconds({
    int seconds = 5,
    ReminderStyle style = ReminderStyle.notification,
    bool insistent = false,
  }) async {
    if (!_initialized) await initialize();
    final delaySec = seconds.clamp(5, 10);
    final scheduledAt = DateTime.now().add(Duration(seconds: delaySec));
    final notificationId = 999900 + delaySec;
    await scheduleItem(
      PlannedNotification(
        id: notificationId,
        title: style == ReminderStyle.alarm
            ? 'Abhyas ${delaySec}s Alarm Test'
            : 'Abhyas ${delaySec}s Reliability Test',
        body: 'If you see this, your device delivered the reminder on time.',
        scheduledAt: scheduledAt,
        payload: 'test:${delaySec}s',
        style: style,
      ),
      insistent: insistent,
    );
    return (notificationId: notificationId, scheduledAt: scheduledAt);
  }

  /// Replaces the rolling 7-day schedule with [planned] notifications.
  Future<void> applySchedule(List<PlannedNotification> planned) async {
    if (!_initialized) await initialize();

    for (final t in _inProcessTimers.values) {
      t.cancel();
    }
    _inProcessTimers.clear();
    await _plugin.cancelAll();

    final now = DateTime.now();
    for (final item in planned) {
      if (!item.scheduledAt.isAfter(now)) continue;
      await scheduleItem(item);
    }
  }

  Future<void> scheduleItem(
    PlannedNotification item, {
    bool insistent = false,
  }) async {
    if (!_initialized) await initialize();
    final now = DateTime.now();
    if (!item.scheduledAt.isAfter(now)) return;

    if (defaultTargetPlatform == TargetPlatform.android) {
      await _scheduleAndroid(item, insistent: insistent);
    } else {
      final delay = item.scheduledAt.difference(now);
      if (delay.inHours <= 24) {
        _inProcessTimers[item.id]?.cancel();
        _inProcessTimers[item.id] = Timer(delay, () {
          _plugin.show(
            id: item.id,
            title: item.title,
            body: item.body,
            notificationDetails: const NotificationDetails(
              windows: WindowsNotificationDetails(),
            ),
            payload: item.payload,
          );
        });
      }
    }
  }

  /// Rebuilds the 7-day rolling reminder window from SQLite (self-healing).
  Future<int> rebuildFromDatabase(AppDatabase db) async {
    final settings = await SettingsRepository(db).watchSettings().first;
    final habits = await HabitRepository(db).watchActiveHabits().first;
    final allLogs = await LogRepository(db).watchAllLogs().first;
    final doubtRepo = DoubtAndMockAlertRepository(db);
    final doubts = await doubtRepo.watchDoubts().first;
    final mockAlerts = await doubtRepo.watchPriorityMockAlerts().first;
    final logsByHabit = <String, List<dynamic>>{};
    for (final l in allLogs) {
      logsByHabit.putIfAbsent(l.habitId, () => []).add(l);
    }
    final planned = ReminderPlanner.plan7DayWindow(
      now: DateTime.now(),
      settings: settings,
      habits: habits,
      logsByHabit: {
        for (final e in logsByHabit.entries) e.key: e.value.cast(),
      },
      doubts: [
        for (final d in doubts)
          DoubtScheduleInput(
            id: d.id,
            title: d.title,
            reminderMinutes: d.reminderMinutes,
            isSolved: d.isSolved,
          ),
      ],
      mockAlerts: [
        for (final m in mockAlerts)
          MockAlertScheduleInput(
            id: m.id,
            title: m.title,
            reminderMinutes: m.reminderMinutes,
            daysMask: m.daysMask,
            isAlarmMode: m.isAlarmMode,
            isCompleted: m.isCompleted,
          ),
      ],
    );
    await applySchedule(planned);
    return planned.length;
  }

  Future<void> _scheduleAndroid(
    PlannedNotification item, {
    bool insistent = false,
  }) async {
    final isAlarm = item.style == ReminderStyle.alarm;
    final shouldInsist = isAlarm || insistent || item.payload.startsWith('mock:');
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        isAlarm ? _alarmChannelId : _reminderChannelId,
        isAlarm ? 'Abhyas Loud Alarms' : 'Habit Reminders',
        channelDescription: isAlarm
            ? 'Loud alarm-style habit and mock test alerts'
            : 'Smart habit and time-block reminders',
        importance: Importance.max,
        priority: Priority.max,
        playSound: true,
        sound: isAlarm && _alarmSoundUri != null
            ? UriAndroidNotificationSound(_alarmSoundUri!)
            : null,
        enableVibration: true,
        vibrationPattern: isAlarm
            ? Int64List.fromList([0, 800, 400, 800, 400, 800])
            : null,
        audioAttributesUsage:
            isAlarm ? AudioAttributesUsage.alarm : AudioAttributesUsage.notification,
        category: isAlarm ? AndroidNotificationCategory.alarm : null,
        additionalFlags: shouldInsist ? Int32List.fromList([4]) : null,
        actions: const [
          AndroidNotificationAction('done', 'Done'),
          AndroidNotificationAction('skip', 'Skip'),
          AndroidNotificationAction('snooze', 'Snooze'),
        ],
      ),
    );
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    final d = item.scheduledAt;
    final tzTime = tz.TZDateTime(
      tz.local,
      d.year,
      d.month,
      d.day,
      d.hour,
      d.minute,
      d.second,
    );
    try {
      await _plugin.zonedSchedule(
        id: item.id,
        title: item.title,
        body: item.body,
        scheduledDate: tzTime,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.alarmClock,
        payload: item.payload,
      );
    } catch (_) {
      // Graceful fallback to inexact delivery when exact-alarm permission is denied.
      await _plugin.zonedSchedule(
        id: item.id,
        title: item.title,
        body: item.body,
        scheduledDate: tzTime,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: item.payload,
      );
    }
  }

  void dispose() {
    for (final t in _inProcessTimers.values) {
      t.cancel();
    }
    _inProcessTimers.clear();
    _tapController.close();
  }
}

final notificationServiceProvider = Provider<NotificationService>((ref) {
  final svc = NotificationService(ref.watch(appDatabaseProvider));
  ref.onDispose(svc.dispose);
  return svc;
});
