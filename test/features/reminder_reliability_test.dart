import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/data/db/database.dart';
import 'package:habit_tracker/data/db/database_provider.dart';
import 'package:habit_tracker/features/settings/reminder_reliability_screen.dart';
import 'package:habit_tracker/platform/reminder_platform_bridge.dart';
import 'package:material_ui/material_ui.dart';

class _FakeBridge implements ReminderPlatformBridge {
  bool notifAllowed = false;
  bool batteryConfirmed = false;
  bool oemConfirmed = false;

  @override
  Future<ReminderPlatformSnapshot> inspect() async {
    return ReminderPlatformSnapshot(
      isWindows: false,
      notificationsEnabled: notifAllowed,
      remindersChannelOk: true,
      alarmsChannelOk: true,
      exactAlarmsAllowed: false,
      manufacturer: 'Xiaomi',
      batteryOptDisabledConfirmed: batteryConfirmed,
      oemAutoStartConfirmed: oemConfirmed,
    );
  }

  @override
  Future<bool> requestNotificationPermission() async {
    notifAllowed = true;
    return true;
  }

  @override
  Future<bool> requestExactAlarmPermission() async => true;

  @override
  Future<void> openBatteryOptimizationSettings() async {}

  @override
  Future<void> openOemAutoStartSettings() async {}

  @override
  Future<void> openAppNotificationSettings() async {}

  @override
  Future<void> setBatteryConfirmed(bool value) async {
    batteryConfirmed = value;
  }

  @override
  Future<void> setOemAutoStartConfirmed(bool value) async {
    oemConfirmed = value;
  }

  @override
  Future<List<int>> getActiveNotificationIds() async => const [999960];

  @override
  Future<int?> getNudgeDismissedUntilMs() async => null;

  @override
  Future<void> dismissNudgeFor7Days() async {}
}

void main() {
  testWidgets('ReminderReliabilityScreen shows checklist and fixes permission',
      (tester) async {
    final db = AppDatabase.inMemory();
    final fake = _FakeBridge();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          reminderPlatformBridgeProvider.overrideWithValue(fake),
        ],
        child: const MaterialApp(
          home: ReminderReliabilityScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notifications allowed'), findsOneWidget);
    expect(find.text('Needs attention'), findsWidgets);

    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();
    expect(fake.notifAllowed, isTrue);

    await tester.scrollUntilVisible(
      find.text('Xiaomi background / auto-start'),
      200,
    );
    expect(find.text('Xiaomi background / auto-start'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await db.close();
  });
}
