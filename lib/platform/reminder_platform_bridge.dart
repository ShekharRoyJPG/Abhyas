import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const _kChannelName = 'com.shekhar.abhyas/reminder_platform';
const _kBatteryConfirmedKey = 'abhyas_battery_opt_confirmed';
const _kOemConfirmedKey = 'abhyas_oem_autostart_confirmed';
const _kNudgeDismissedUntilKey = 'abhyas_reliability_nudge_dismissed_until';

class ReminderPlatformSnapshot {
  const ReminderPlatformSnapshot({
    required this.isWindows,
    required this.notificationsEnabled,
    required this.remindersChannelOk,
    required this.alarmsChannelOk,
    required this.exactAlarmsAllowed,
    required this.manufacturer,
    required this.batteryOptDisabledConfirmed,
    required this.oemAutoStartConfirmed,
  });

  final bool isWindows;
  final bool notificationsEnabled;
  final bool remindersChannelOk;
  final bool alarmsChannelOk;
  final bool exactAlarmsAllowed;
  final String manufacturer;
  final bool batteryOptDisabledConfirmed;
  final bool oemAutoStartConfirmed;
}

/// Platform abstraction for Android permissions, OEM settings, and confirmations.
abstract class ReminderPlatformBridge {
  Future<ReminderPlatformSnapshot> inspect();
  Future<bool> requestNotificationPermission();
  Future<bool> requestExactAlarmPermission();
  Future<void> openBatteryOptimizationSettings();
  Future<void> openOemAutoStartSettings();
  Future<void> openAppNotificationSettings();
  Future<void> setBatteryConfirmed(bool value);
  Future<void> setOemAutoStartConfirmed(bool value);
  Future<List<int>> getActiveNotificationIds();
  Future<int?> getNudgeDismissedUntilMs();
  Future<void> dismissNudgeFor7Days();
}

class MethodChannelReminderPlatformBridge implements ReminderPlatformBridge {
  MethodChannelReminderPlatformBridge(this._notificationsPlugin);

  final FlutterLocalNotificationsPlugin _notificationsPlugin;
  final MethodChannel _channel = const MethodChannel(_kChannelName);
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  Future<ReminderPlatformSnapshot> inspect() async {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.windows) {
      return const ReminderPlatformSnapshot(
        isWindows: true,
        notificationsEnabled: true,
        remindersChannelOk: true,
        alarmsChannelOk: true,
        exactAlarmsAllowed: true,
        manufacturer: 'Windows',
        batteryOptDisabledConfirmed: true,
        oemAutoStartConfirmed: true,
      );
    }

    bool notifEnabled = true;
    bool remChannelOk = true;
    bool alarmChannelOk = true;
    bool exactAllowed = true;
    String manufacturer = '';

    final android = _notificationsPlugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      notifEnabled = (await android.areNotificationsEnabled()) ?? true;
      exactAllowed = (await android.canScheduleExactNotifications()) ?? false;
      final channels = await android.getNotificationChannels();
      if (channels != null && channels.isNotEmpty) {
        for (final ch in channels) {
          if (ch.id == 'habit_reminders_v4') {
            remChannelOk = ch.importance.value >= Importance.defaultImportance.value;
          } else if (ch.id == 'abhyas_alarms_v3') {
            alarmChannelOk = ch.importance.value >= Importance.high.value;
          }
        }
      }
    }

    try {
      manufacturer =
          await _channel.invokeMethod<String>('getManufacturer') ?? '';
    } catch (_) {}

    var batteryConfirmed = false;
    var oemConfirmed = false;
    try {
      batteryConfirmed =
          (await _storage.read(key: _kBatteryConfirmedKey)) == 'true';
      oemConfirmed = (await _storage.read(key: _kOemConfirmedKey)) == 'true';
    } catch (_) {}

    return ReminderPlatformSnapshot(
      isWindows: false,
      notificationsEnabled: notifEnabled,
      remindersChannelOk: remChannelOk,
      alarmsChannelOk: alarmChannelOk,
      exactAlarmsAllowed: exactAllowed,
      manufacturer: manufacturer,
      batteryOptDisabledConfirmed: batteryConfirmed,
      oemAutoStartConfirmed: oemConfirmed,
    );
  }

  @override
  Future<bool> requestNotificationPermission() async {
    final android = _notificationsPlugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    return (await android?.requestNotificationsPermission()) ?? true;
  }

  @override
  Future<bool> requestExactAlarmPermission() async {
    final android = _notificationsPlugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    return (await android?.requestExactAlarmsPermission()) ?? false;
  }

  @override
  Future<void> openBatteryOptimizationSettings() async {
    try {
      await _channel.invokeMethod('openBatteryOptimizationSettings');
    } catch (_) {}
  }

  @override
  Future<void> openOemAutoStartSettings() async {
    try {
      await _channel.invokeMethod('openOemAutoStartSettings');
    } catch (_) {}
  }

  @override
  Future<void> openAppNotificationSettings() async {
    try {
      await _channel.invokeMethod('openAppNotificationSettings');
    } catch (_) {}
  }

  @override
  Future<void> setBatteryConfirmed(bool value) async {
    try {
      await _storage.write(key: _kBatteryConfirmedKey, value: '$value');
    } catch (_) {}
  }

  @override
  Future<void> setOemAutoStartConfirmed(bool value) async {
    try {
      await _storage.write(key: _kOemConfirmedKey, value: '$value');
    } catch (_) {}
  }

  @override
  Future<List<int>> getActiveNotificationIds() async {
    try {
      final active = await _notificationsPlugin.getActiveNotifications();
      return active.map((a) => a.id).whereType<int>().toList();
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<int?> getNudgeDismissedUntilMs() async {
    try {
      final raw = await _storage.read(key: _kNudgeDismissedUntilKey);
      return raw == null ? null : int.tryParse(raw);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> dismissNudgeFor7Days() async {
    final until = DateTime.now()
        .add(const Duration(days: 7))
        .millisecondsSinceEpoch;
    try {
      await _storage.write(key: _kNudgeDismissedUntilKey, value: '$until');
    } catch (_) {}
  }
}

final reminderPlatformBridgeProvider = Provider<ReminderPlatformBridge>((ref) {
  return MethodChannelReminderPlatformBridge(FlutterLocalNotificationsPlugin());
});
