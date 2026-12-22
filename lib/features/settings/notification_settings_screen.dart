import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/notifications/notification_service.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/reminder_planner.dart';
import '../../domain/models/app_settings.dart';
import '../../platform/platform_info.dart';
import '../reminders/reminder_alarm_screen.dart';
import 'reminder_reliability_screen.dart';

class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final repo = ref.read(settingsRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications & Reminders')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Test notification'),
                  subtitle: const Text('Send a sample reminder right now'),
                  trailing: FilledButton.tonal(
                    onPressed: () async {
                      final svc = ref.read(notificationServiceProvider);
                      await svc.requestPermissionIfNeeded();
                      await svc.showTestNotification();
                    },
                    child: const Text('Send'),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.timer_outlined),
                  title: const Text('Scheduled test (5 seconds)'),
                  subtitle: const Text('Verifies scheduled OS delivery'),
                  trailing: TextButton(
                    onPressed: () async {
                      final svc = ref.read(notificationServiceProvider);
                      await svc.requestPermissionIfNeeded();
                      await svc.scheduleTestNotificationIn5s();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Test reminder scheduled in 5 seconds.'),
                          ),
                        );
                      }
                    },
                    child: const Text('In 5s'),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.alarm),
                  title: const Text('Preview Alarm Screen'),
                  subtitle: const Text('Full-screen dark-readable alarm UI'),
                  trailing: TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        fullscreenDialog: true,
                        builder: (_) => ReminderAlarmScreen(
                          habitName: 'Quant 50 PYQs',
                          targetSummary: 'Target: 50 questions',
                          snoozeMinutes: settings.defaultSnoozeMinutes,
                        ),
                      ),
                    ),
                    child: const Text('Preview'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.shield_outlined),
              title: const Text('Make reminders reliable'),
              subtitle: const Text(
                'Battery optimization, autostart & exact alarm guide',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ReminderReliabilityScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(
                PlatformInfo.isWindows
                    ? 'Windows Delivery Guarantee'
                    : 'Android Delivery & Battery',
              ),
              subtitle: Text(
                PlatformInfo.isWindows
                    ? 'Windows uses an in-process scheduler while the app is open. System-tray & launch-at-startup toggles are saved; native tray/autostart hooks require Visual Studio C++ tools at build time.'
                    : 'Android schedules a rolling 7-day window via OS alarms (with inexact fallback if exact-alarm permission is restricted). Disable aggressive battery optimization if reminders are delayed.',
              ),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Quiet hours (22:00 – 07:00)'),
            subtitle: const Text('Suppresses reminders during sleep hours'),
            value: settings.quietHoursStart != null,
            onChanged: (enabled) {
              if (enabled) {
                repo.updateSettings(
                  quietHoursStart: 22 * 60,
                  quietHoursEnd: 7 * 60,
                );
              } else {
                repo.updateSettings(clearQuietHours: true);
              }
            },
          ),
          SwitchListTile(
            title: const Text('Evening streak-at-risk nudge (20:30)'),
            subtitle: const Text(
              'Single daily nudge listing incomplete habits with active streaks',
            ),
            value: settings.eveningNudgeTime != null,
            onChanged: (enabled) {
              if (enabled) {
                repo.updateSettings(eveningNudgeTime: 20 * 60 + 30);
              } else {
                repo.updateSettings(clearEveningNudge: true);
              }
            },
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<int>(
            initialValue: settings.defaultSnoozeMinutes,
            decoration: const InputDecoration(
              labelText: 'Default snooze duration',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: 5, child: Text('5 minutes')),
              DropdownMenuItem(value: 10, child: Text('10 minutes')),
              DropdownMenuItem(value: 15, child: Text('15 minutes')),
              DropdownMenuItem(value: 30, child: Text('30 minutes')),
            ],
            onChanged: (v) {
              if (v != null) repo.updateSettings(defaultSnoozeMinutes: v);
            },
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Close to system tray (Windows)'),
            value: settings.closeToTray,
            onChanged: (v) => repo.updateSettings(closeToTray: v),
          ),
          SwitchListTile(
            title: const Text('Launch at startup (Windows)'),
            value: settings.launchAtStartup,
            onChanged: (v) => repo.updateSettings(launchAtStartup: v),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () async {
              final habits =
                  ref.read(activeHabitsProvider).asData?.value ?? const [];
              final allLogs =
                  ref.read(allLogsProvider).asData?.value ?? const [];
              final logsByHabit = <String, List<dynamic>>{};
              for (final l in allLogs) {
                logsByHabit.putIfAbsent(l.habitId, () => []).add(l);
              }
              final planned = ReminderPlanner.plan7DayWindow(
                now: DateTime.now(),
                settings: settings,
                habits: habits,
                logsByHabit: {
                  for (final e in logsByHabit.entries)
                    e.key: e.value.cast(),
                },
              );
              await ref.read(notificationServiceProvider).applySchedule(planned);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Scheduled ${planned.length} reminders for the next 7 days.',
                    ),
                  ),
                );
              }
            },
            icon: const Icon(Icons.sync),
            label: const Text('Rebuild 7-Day Schedule Now'),
          ),
        ],
      ),
    );
  }
}
