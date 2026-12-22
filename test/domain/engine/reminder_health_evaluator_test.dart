import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/domain/engine/reminder_health_evaluator.dart';

void main() {
  group('ReminderHealthEvaluator', () {
    test('returns honest note and no issues on Windows', () {
      final report = ReminderHealthEvaluator.evaluate(
        const ReminderHealthInput(
          isWindows: true,
          notificationsEnabled: false,
          remindersChannelOk: false,
          alarmsChannelOk: false,
          exactAlarmsAllowed: false,
          batteryOptDisabledConfirmed: false,
          oemAutoStartConfirmed: false,
        ),
      );
      expect(report.hasAnyIssue, isFalse);
      expect(report.windowsNote, contains('running or in the tray'));
    });

    test('flags missing permissions, channels, battery, and OEM autostart', () {
      final report = ReminderHealthEvaluator.evaluate(
        const ReminderHealthInput(
          isWindows: false,
          notificationsEnabled: false,
          remindersChannelOk: false,
          alarmsChannelOk: true,
          exactAlarmsAllowed: false,
          batteryOptDisabledConfirmed: false,
          oemAutoStartConfirmed: false,
          manufacturer: 'Xiaomi',
          hasAlarmReminders: true,
        ),
      );
      expect(report.hasAnyIssue, isTrue);
      final byId = {for (final c in report.checks) c.id: c};
      expect(byId['notifications']!.status, HealthCheckStatus.needsAttention);
      expect(byId['channels']!.status, HealthCheckStatus.needsAttention);
      expect(byId['exact_alarms']!.status, HealthCheckStatus.needsAttention);
      expect(byId['battery']!.status, HealthCheckStatus.needsAttention);
      expect(byId['oem_autostart']!.status, HealthCheckStatus.needsAttention);
    });

    test('passes when all Android checks are satisfied and skips OEM on Pixel',
        () {
      final report = ReminderHealthEvaluator.evaluate(
        const ReminderHealthInput(
          isWindows: false,
          notificationsEnabled: true,
          remindersChannelOk: true,
          alarmsChannelOk: true,
          exactAlarmsAllowed: false,
          batteryOptDisabledConfirmed: true,
          oemAutoStartConfirmed: false,
          manufacturer: 'Google',
          hasAlarmReminders: false,
        ),
      );
      expect(report.hasAnyIssue, isFalse);
      final byId = {for (final c in report.checks) c.id: c};
      expect(byId['exact_alarms']!.status, HealthCheckStatus.notApplicable);
      expect(byId['oem_autostart']!.status, HealthCheckStatus.notApplicable);
    });
  });
}
