import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/db/database.dart';
import '../../data/notifications/notification_service.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/reminder_health_evaluator.dart';
import '../../domain/models/enums.dart';
import '../../platform/reminder_platform_bridge.dart';

final _recentHealthLogsProvider = StreamProvider<List<ReminderHealthLogRow>>((ref) {
  return ref.watch(reminderHealthRepositoryProvider).watchRecentLogs();
});

/// Guided Reminder Reliability Center (Settings -> Reminders -> Reliability check).
class ReminderReliabilityScreen extends ConsumerStatefulWidget {
  const ReminderReliabilityScreen({super.key});

  @override
  ConsumerState<ReminderReliabilityScreen> createState() =>
      _ReminderReliabilityScreenState();
}

class _ReminderReliabilityScreenState
    extends ConsumerState<ReminderReliabilityScreen> {
  ReminderPlatformSnapshot? _snapshot;
  Timer? _checkTimer;
  Timer? _countdownTimer;
  int _secondsRemaining = 0;
  bool _verifyingDelivery = false;
  bool _testAsAlarm = false;
  bool _testInsistent = false;
  int _testDelaySeconds = 5;
  String? _pendingConfirmationLogId;

  @override
  void initState() {
    super.initState();
    _refreshSnapshot();
  }

  @override
  void dispose() {
    _checkTimer?.cancel();
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> _refreshSnapshot() async {
    final snap = await ref.read(reminderPlatformBridgeProvider).inspect();
    if (mounted) setState(() => _snapshot = snap);
  }

  Future<void> _runFix(HealthFixAction action) async {
    final bridge = ref.read(reminderPlatformBridgeProvider);
    switch (action) {
      case HealthFixAction.none:
        return;
      case HealthFixAction.requestNotificationPermission:
        await bridge.requestNotificationPermission();
      case HealthFixAction.openNotificationSettings:
        await bridge.openAppNotificationSettings();
      case HealthFixAction.requestExactAlarmPermission:
        await bridge.requestExactAlarmPermission();
      case HealthFixAction.openBatterySettings:
        await bridge.openBatteryOptimizationSettings();
      case HealthFixAction.openOemAutoStartSettings:
        await bridge.openOemAutoStartSettings();
    }
    await _refreshSnapshot();
  }

  Future<void> _startQuickTest() async {
    final svc = ref.read(notificationServiceProvider);
    await svc.requestPermissionIfNeeded();
    if (_testAsAlarm) {
      await svc.requestExactAlarmsIfNeeded();
    }
    final delaySec = _testDelaySeconds;
    final scheduled = await svc.scheduleTestReminderInSeconds(
      seconds: delaySec,
      style: _testAsAlarm ? ReminderStyle.alarm : ReminderStyle.notification,
      insistent: _testInsistent,
    );

    _checkTimer?.cancel();
    _countdownTimer?.cancel();
    setState(() {
      _secondsRemaining = delaySec;
      _verifyingDelivery = false;
      _pendingConfirmationLogId = null;
    });

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_secondsRemaining <= 1) {
        t.cancel();
        setState(() {
          _secondsRemaining = 0;
          _verifyingDelivery = true;
        });
      } else {
        setState(() => _secondsRemaining -= 1);
      }
    });

    _checkTimer = Timer(Duration(seconds: delaySec + 2), () async {
      if (!mounted) return;
      final activeIds = await ref
          .read(reminderPlatformBridgeProvider)
          .getActiveNotificationIds();
      final delivered = activeIds.contains(scheduled.notificationId);
      final logId = await ref.read(reminderHealthRepositoryProvider).recordCheck(
            scheduledAtUtc: scheduled.scheduledAt.toUtc().millisecondsSinceEpoch,
            checkedAtUtc: DateTime.now().toUtc().millisecondsSinceEpoch,
            notificationId: scheduled.notificationId,
            deliveredByOs: delivered,
            note: _testAsAlarm
                ? 'Alarm-style ${delaySec}s test'
                : 'Standard ${delaySec}s test',
          );
      if (mounted) {
        setState(() {
          _secondsRemaining = 0;
          _verifyingDelivery = false;
          _pendingConfirmationLogId = logId;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final snap = _snapshot;
    final habits = ref.watch(activeHabitsProvider).asData?.value ?? const [];
    final hasAlarmReminders = habits.any(
      (h) => h.reminders.any((r) => r.enabled && r.style == ReminderStyle.alarm),
    );
    final recentLogs =
        ref.watch(_recentHealthLogsProvider).asData?.value ?? const [];

    final report = snap == null
        ? null
        : ReminderHealthEvaluator.evaluate(
            ReminderHealthInput(
              isWindows: snap.isWindows,
              notificationsEnabled: snap.notificationsEnabled,
              remindersChannelOk: snap.remindersChannelOk,
              alarmsChannelOk: snap.alarmsChannelOk,
              exactAlarmsAllowed: snap.exactAlarmsAllowed,
              batteryOptDisabledConfirmed: snap.batteryOptDisabledConfirmed,
              oemAutoStartConfirmed: snap.oemAutoStartConfirmed,
              manufacturer: snap.manufacturer,
              hasAlarmReminders: hasAlarmReminders,
            ),
          );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminder Reliability Check'),
        actions: [
          IconButton(
            tooltip: 'Re-check',
            icon: const Icon(Icons.refresh),
            onPressed: _refreshSnapshot,
          ),
        ],
      ),
      body: report == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (report.windowsNote != null)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.desktop_windows_outlined),
                      title: const Text('Windows Reminders'),
                      subtitle: Text(report.windowsNote!),
                    ),
                  ),
                for (final item in report.checks) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ),
                              _StatusChip(status: item.status),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.description,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),
                          if (item.fixAction != HealthFixAction.none ||
                              item.requiresManualConfirm) ...[
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                if (item.fixAction != HealthFixAction.none)
                                  FilledButton.tonal(
                                    onPressed: () => _runFix(item.fixAction),
                                    child: Text(item.fixLabel ?? 'Fix'),
                                  ),
                                if (item.id == 'battery')
                                  FilterChip(
                                    label: const Text('I set Unrestricted'),
                                    selected: snap!.batteryOptDisabledConfirmed,
                                    onSelected: (v) async {
                                      await ref
                                          .read(reminderPlatformBridgeProvider)
                                          .setBatteryConfirmed(v);
                                      await _refreshSnapshot();
                                    },
                                  ),
                                if (item.id == 'oem_autostart' &&
                                    item.requiresManualConfirm)
                                  FilterChip(
                                    label: const Text('I enabled auto-start'),
                                    selected: snap!.oemAutoStartConfirmed,
                                    onSelected: (v) async {
                                      await ref
                                          .read(reminderPlatformBridgeProvider)
                                          .setOemAutoStartConfirmed(v);
                                      await _refreshSnapshot();
                                    },
                                  ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                const Divider(height: 24),
                Text(
                  'Quick Live Delivery Test (5s / 10s)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Schedules a real reminder 5 or 10 seconds from now and verifies whether Android delivered it.',
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          children: [
                            ChoiceChip(
                              label: const Text('5 seconds'),
                              selected: _testDelaySeconds == 5,
                              onSelected: _secondsRemaining > 0
                                  ? null
                                  : (_) =>
                                      setState(() => _testDelaySeconds = 5),
                            ),
                            ChoiceChip(
                              label: const Text('10 seconds'),
                              selected: _testDelaySeconds == 10,
                              onSelected: _secondsRemaining > 0
                                  ? null
                                  : (_) =>
                                      setState(() => _testDelaySeconds = 10),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Use loud Alarm-style ring'),
                          value: _testAsAlarm,
                          onChanged: (v) => setState(() {
                            _testAsAlarm = v;
                            _testInsistent = v;
                          }),
                        ),
                        if (_testAsAlarm)
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Insistent ring until dismissed'),
                            value: _testInsistent,
                            onChanged: (v) =>
                                setState(() => _testInsistent = v),
                          ),
                        const SizedBox(height: 8),
                        FilledButton.icon(
                          onPressed: (_secondsRemaining > 0 || _verifyingDelivery)
                              ? null
                              : _startQuickTest,
                          icon: const Icon(Icons.timer_outlined),
                          label: Text(
                            _secondsRemaining > 0
                                ? 'Ringing in ${_secondsRemaining}s...'
                                : (_verifyingDelivery
                                    ? 'Checking delivery...'
                                    : 'Send test reminder in ${_testDelaySeconds}s'),
                          ),
                        ),
                        if (_pendingConfirmationLogId != null) ...[
                          const SizedBox(height: 12),
                          const Text(
                            'Did it ring?',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            children: [
                              FilledButton.tonalIcon(
                                icon: const Icon(Icons.check),
                                label: const Text('Yes, it rang'),
                                onPressed: () async {
                                  await ref
                                      .read(reminderHealthRepositoryProvider)
                                      .setUserConfirmation(
                                        _pendingConfirmationLogId!,
                                        true,
                                      );
                                  if (mounted) {
                                    setState(
                                      () => _pendingConfirmationLogId = null,
                                    );
                                  }
                                },
                              ),
                              OutlinedButton.icon(
                                icon: const Icon(Icons.close),
                                label: const Text('No, missed'),
                                onPressed: () async {
                                  await ref
                                      .read(reminderHealthRepositoryProvider)
                                      .setUserConfirmation(
                                        _pendingConfirmationLogId!,
                                        false,
                                      );
                                  if (mounted) {
                                    setState(
                                      () => _pendingConfirmationLogId = null,
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (recentLogs.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Recent Test Results (Last 30)',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  for (final log in recentLogs)
                    Card(
                      child: ListTile(
                        dense: true,
                        leading: Icon(
                          log.userConfirmed == true || log.deliveredByOs
                              ? Icons.check_circle_outline
                              : Icons.warning_amber_outlined,
                          color: log.userConfirmed == false
                              ? Theme.of(context).colorScheme.error
                              : Theme.of(context).colorScheme.primary,
                        ),
                        title: Text(
                          DateFormat('d MMM, HH:mm:ss').format(
                            DateTime.fromMillisecondsSinceEpoch(
                              log.checkedAtUtc,
                            ).toLocal(),
                          ),
                        ),
                        subtitle: Text(
                          [
                            log.deliveredByOs
                                ? 'OS active: Yes'
                                : 'OS active: No',
                            if (log.userConfirmed != null)
                              log.userConfirmed!
                                  ? 'You: Rang'
                                  : 'You: Missed',
                            if (log.note != null) log.note!,
                          ].join(' · '),
                        ),
                      ),
                    ),
                ],
              ],
            ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final HealthCheckStatus status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (label, bg, fg) = switch (status) {
      HealthCheckStatus.ok => (
          'OK',
          scheme.primary.withValues(alpha: 0.16),
          scheme.primary,
        ),
      HealthCheckStatus.needsAttention => (
          'Needs attention',
          scheme.error.withValues(alpha: 0.16),
          scheme.error,
        ),
      HealthCheckStatus.notApplicable => (
          'Not applicable',
          scheme.surfaceContainerHighest,
          scheme.onSurfaceVariant,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
