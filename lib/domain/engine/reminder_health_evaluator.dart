enum HealthCheckStatus {
  ok,
  needsAttention,
  notApplicable,
}

enum HealthFixAction {
  none,
  requestNotificationPermission,
  openNotificationSettings,
  requestExactAlarmPermission,
  openBatterySettings,
  openOemAutoStartSettings,
}

class ReminderHealthInput {
  const ReminderHealthInput({
    required this.isWindows,
    required this.notificationsEnabled,
    required this.remindersChannelOk,
    required this.alarmsChannelOk,
    required this.exactAlarmsAllowed,
    required this.batteryOptDisabledConfirmed,
    required this.oemAutoStartConfirmed,
    this.manufacturer = '',
    this.hasAlarmReminders = false,
  });

  final bool isWindows;
  final bool notificationsEnabled;
  final bool remindersChannelOk;
  final bool alarmsChannelOk;
  final bool exactAlarmsAllowed;
  final bool batteryOptDisabledConfirmed;
  final bool oemAutoStartConfirmed;
  final String manufacturer;
  final bool hasAlarmReminders;
}

class ReminderCheckItem {
  const ReminderCheckItem({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.fixAction,
    this.fixLabel,
    this.requiresManualConfirm = false,
  });

  final String id;
  final String title;
  final String description;
  final HealthCheckStatus status;
  final HealthFixAction fixAction;
  final String? fixLabel;
  final bool requiresManualConfirm;
}

class ReminderHealthReport {
  const ReminderHealthReport({
    required this.checks,
    required this.hasAnyIssue,
    this.windowsNote,
  });

  final List<ReminderCheckItem> checks;
  final bool hasAnyIssue;
  final String? windowsNote;
}

/// Pure-Dart evaluator for Android & Windows reminder reliability checks.
abstract final class ReminderHealthEvaluator {
  static const List<String> _aggressiveOems = [
    'xiaomi',
    'redmi',
    'poco',
    'realme',
    'oppo',
    'vivo',
    'iqoo',
    'oneplus',
    'samsung',
    'huawei',
    'honor',
    'tecno',
    'infinix',
  ];

  static bool isAggressiveOem(String manufacturer) {
    final m = manufacturer.trim().toLowerCase();
    if (m.isEmpty) return false;
    return _aggressiveOems.any((oem) => m.contains(oem));
  }

  static ReminderHealthReport evaluate(ReminderHealthInput input) {
    if (input.isWindows) {
      return const ReminderHealthReport(
        checks: [
          ReminderCheckItem(
            id: 'windows_delivery',
            title: 'Desktop reminders',
            description:
                'Reminders ring only while Abhyas is running or in the tray.',
            status: HealthCheckStatus.notApplicable,
            fixAction: HealthFixAction.none,
          ),
        ],
        hasAnyIssue: false,
        windowsNote:
            'Reminders ring only while Abhyas is running or in the tray.',
      );
    }

    final notifOk = input.notificationsEnabled;
    final channelsOk = input.remindersChannelOk && input.alarmsChannelOk;
    final exactOk = input.exactAlarmsAllowed;
    final batteryOk = input.batteryOptDisabledConfirmed;
    final aggressiveOem = isAggressiveOem(input.manufacturer);
    final oemOk = !aggressiveOem || input.oemAutoStartConfirmed;

    final checks = <ReminderCheckItem>[
      ReminderCheckItem(
        id: 'notifications',
        title: 'Notifications allowed',
        description: notifOk
            ? 'Abhyas is allowed to post notifications.'
            : 'Turn on notifications so reminders can appear.',
        status:
            notifOk ? HealthCheckStatus.ok : HealthCheckStatus.needsAttention,
        fixAction: notifOk
            ? HealthFixAction.none
            : HealthFixAction.requestNotificationPermission,
        fixLabel: notifOk ? null : 'Allow',
      ),
      ReminderCheckItem(
        id: 'channels',
        title: 'Reminder & Alarm channels enabled',
        description: channelsOk
            ? 'Both Reminder and Alarm channels are active at high importance.'
            : 'One or more notification channels were muted or lowered in system settings.',
        status: channelsOk
            ? HealthCheckStatus.ok
            : HealthCheckStatus.needsAttention,
        fixAction: channelsOk
            ? HealthFixAction.none
            : HealthFixAction.openNotificationSettings,
        fixLabel: channelsOk ? null : 'Open settings',
      ),
      ReminderCheckItem(
        id: 'exact_alarms',
        title: 'Exact alarms (optional)',
        description: exactOk
            ? 'Exact timing is allowed for on-the-minute reminders.'
            : 'Optional: without exact alarms, Abhyas still works using inexact delivery (a few minutes variance).',
        status: exactOk
            ? HealthCheckStatus.ok
            : (input.hasAlarmReminders
                ? HealthCheckStatus.needsAttention
                : HealthCheckStatus.notApplicable),
        fixAction: exactOk
            ? HealthFixAction.none
            : HealthFixAction.requestExactAlarmPermission,
        fixLabel: exactOk ? null : 'Allow exact',
      ),
      ReminderCheckItem(
        id: 'battery',
        title: 'Battery optimization',
        description: batteryOk
            ? 'You confirmed Abhyas is set to Unrestricted battery.'
            : 'Set Battery to Unrestricted so Android Doze does not delay reminders.',
        status:
            batteryOk ? HealthCheckStatus.ok : HealthCheckStatus.needsAttention,
        fixAction: HealthFixAction.openBatterySettings,
        fixLabel: 'Open battery',
        requiresManualConfirm: true,
      ),
      ReminderCheckItem(
        id: 'oem_autostart',
        title: aggressiveOem
            ? '${input.manufacturer} background / auto-start'
            : 'Background / auto-start',
        description: !aggressiveOem
            ? 'Standard Android background rules apply on this device.'
            : (oemOk
                ? 'You confirmed auto-start / background activity is allowed.'
                : 'Enable Auto-start / Allow background activity for ${input.manufacturer} so killed-app reminders ring.'),
        status: !aggressiveOem
            ? HealthCheckStatus.notApplicable
            : (oemOk
                ? HealthCheckStatus.ok
                : HealthCheckStatus.needsAttention),
        fixAction: !aggressiveOem
            ? HealthFixAction.none
            : HealthFixAction.openOemAutoStartSettings,
        fixLabel: !aggressiveOem ? null : 'Open settings',
        requiresManualConfirm: aggressiveOem,
      ),
      const ReminderCheckItem(
        id: 'dnd_info',
        title: 'Do Not Disturb (info)',
        description:
            'If Do Not Disturb is on, only Alarm-style reminders or starred apps can make sound.',
        status: HealthCheckStatus.notApplicable,
        fixAction: HealthFixAction.none,
      ),
    ];

    final hasIssue = checks.any((c) => c.status == HealthCheckStatus.needsAttention);

    return ReminderHealthReport(
      checks: checks,
      hasAnyIssue: hasIssue,
    );
  }
}
