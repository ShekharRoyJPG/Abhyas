import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/utils/date_keys.dart';
import '../../data/db/database.dart';
import '../../data/db/database_provider.dart';
import '../../data/notifications/notification_service.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/study_and_fitness.dart';

class MocksAndErrorsScreen extends ConsumerStatefulWidget {
  const MocksAndErrorsScreen({super.key});

  @override
  ConsumerState<MocksAndErrorsScreen> createState() =>
      _MocksAndErrorsScreenState();
}

class _MocksAndErrorsScreenState extends ConsumerState<MocksAndErrorsScreen> {
  bool _onlyUnresolved = true;

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final attempts = ref.watch(testAttemptsProvider).asData?.value ?? const [];
    final priorityAlerts =
        ref.watch(priorityMockAlertsProvider).asData?.value ?? const [];
    final errors = ref.watch(errorNotesProvider).asData?.value ?? const [];
    final subjects = ref.watch(subjectsProvider).asData?.value ?? const [];

    final visibleErrors = _onlyUnresolved
        ? errors.where((e) => !e.resolved).toList()
        : errors;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mocks & Error Notebook'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Mock Log'),
              Tab(text: 'Priority Alerts'),
              Tab(text: 'Error Notebook'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Mock Tests
            Scaffold(
              body: attempts.isEmpty
                  ? const Center(child: Text('No mock tests logged yet.'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: attempts.length,
                      itemBuilder: (_, i) {
                        final a = attempts[i];
                        return Card(
                          child: ListTile(
                            title: Text(
                              '${a.platformName} · ${a.examTier} (${a.dateKey})',
                            ),
                            subtitle: Text(
                              'Score: ${a.total}/${a.maxScore} (${a.scorePercent.toStringAsFixed(1)}%) · Acc: ${a.accuracyPercent.toStringAsFixed(1)}%${a.topLeak != null ? '\nLeak: ${a.topLeak}' : ''}',
                            ),
                            trailing: a.percentile != null
                                ? Chip(
                                    label: Text(
                                      '${a.percentile!.toStringAsFixed(1)}%ile',
                                    ),
                                  )
                                : null,
                          ),
                        );
                      },
                    ),
              floatingActionButton: FloatingActionButton.extended(
                heroTag: 'add_mock',
                onPressed: () => _showAddMockDialog(
                  context,
                  DateKeys.todayKey(DateTime.now(), settings.dayRolloverHour),
                ),
                icon: const Icon(Icons.add),
                label: const Text('Log Mock'),
              ),
            ),

            // Tab 2: Priority Alerts
            Scaffold(
              body: priorityAlerts.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'No priority mock alerts yet. Add one in Ring or Loud Alarm mode.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: priorityAlerts.length,
                      itemBuilder: (_, i) {
                        final a = priorityAlerts[i];
                        final hh = (a.reminderMinutes ~/ 60)
                            .toString()
                            .padLeft(2, '0');
                        final mm = (a.reminderMinutes % 60)
                            .toString()
                            .padLeft(2, '0');
                        final modeText =
                            a.isAlarmMode ? 'Loud Alarm' : 'Ring (Normal)';
                        final schedText = a.daysMask == null || a.daysMask == 127
                            ? 'Every Day'
                            : 'Specific Days';
                        return Card(
                          child: CheckboxListTile(
                            value: a.isCompleted,
                            title: Text(
                              a.title,
                              style: TextStyle(
                                decoration: a.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: Text(
                              a.isCompleted
                                  ? 'Completed · Alert stopped'
                                  : '$hh:$mm · $modeText · $schedText',
                            ),
                            secondary: IconButton(
                              tooltip: 'Delete',
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () async {
                                await ref
                                    .read(doubtAndMockAlertRepositoryProvider)
                                    .deletePriorityMockAlert(a.id);
                                await ref
                                    .read(notificationServiceProvider)
                                    .rebuildFromDatabase(
                                      ref.read(appDatabaseProvider),
                                    );
                              },
                            ),
                            onChanged: (val) async {
                              await ref
                                  .read(doubtAndMockAlertRepositoryProvider)
                                  .setMockAlertCompleted(a.id, val ?? false);
                              await ref
                                  .read(notificationServiceProvider)
                                  .rebuildFromDatabase(
                                    ref.read(appDatabaseProvider),
                                  );
                            },
                          ),
                        );
                      },
                    ),
              floatingActionButton: FloatingActionButton.extended(
                heroTag: 'add_priority_mock',
                onPressed: () => _showAddPriorityAlertDialog(context),
                icon: const Icon(Icons.notifications_active_outlined),
                label: const Text('Add Priority Alert'),
              ),
            ),

            // Tab 3: Error Notebook
            Scaffold(
              body: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Unresolved only'),
                    value: _onlyUnresolved,
                    onChanged: (v) => setState(() => _onlyUnresolved = v),
                  ),
                  Expanded(
                    child: visibleErrors.isEmpty
                        ? const Center(child: Text('No error notes.'))
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: visibleErrors.length,
                            itemBuilder: (_, i) {
                              final e = visibleErrors[i];
                              return Card(
                                child: CheckboxListTile(
                                  value: e.resolved,
                                  onChanged: (val) => ref
                                      .read(testRepositoryProvider)
                                      .toggleErrorResolved(e.id, val ?? false),
                                  title: Text('${e.topic} (${e.mistakeType.name})'),
                                  subtitle: Text(e.note),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
              floatingActionButton: FloatingActionButton.extended(
                heroTag: 'add_error',
                onPressed: () => _showAddErrorDialog(context, subjects),
                icon: const Icon(Icons.add),
                label: const Text('Add Error'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddMockDialog(BuildContext context, String todayKey) async {
    final platformCtrl = TextEditingController(text: 'Testbook');
    final tierCtrl = TextEditingController(text: 'Tier-1');
    final totalCtrl = TextEditingController();
    final maxCtrl = TextEditingController(text: '200');
    final accCtrl = TextEditingController(text: '85');
    final pctCtrl = TextEditingController();
    final leakCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log Mock Attempt'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: platformCtrl,
                decoration: const InputDecoration(
                  labelText: 'Platform',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: tierCtrl,
                decoration: const InputDecoration(
                  labelText: 'Exam Tier',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: totalCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Score',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: maxCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Max Score',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: accCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Accuracy %',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: pctCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Percentile',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: leakCtrl,
                decoration: const InputDecoration(
                  labelText: 'Top leak / Action item',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (ok == true) {
      final total = double.tryParse(totalCtrl.text.trim()) ?? 0;
      final max = double.tryParse(maxCtrl.text.trim()) ?? 200;
      final acc = double.tryParse(accCtrl.text.trim()) ?? 0;
      final pct = double.tryParse(pctCtrl.text.trim());
      await ref.read(testRepositoryProvider).upsertTestAttempt(
            TestAttempt(
              id: const Uuid().v4(),
              dateKey: todayKey,
              platformName: platformCtrl.text.trim(),
              examTier: tierCtrl.text.trim(),
              total: total,
              maxScore: max <= 0 ? 200 : max,
              scorePercent: max > 0 ? (total / max) * 100 : 0,
              accuracyPercent: acc,
              percentile: pct,
              topLeak:
                  leakCtrl.text.trim().isEmpty ? null : leakCtrl.text.trim(),
            ),
          );
    }
  }

  Future<void> _showAddErrorDialog(
    BuildContext context,
    List<SubjectRow> subjects,
  ) async {
    if (subjects.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add a Subject in Syllabus & Study first.')),
      );
      return;
    }
    var subjectId = subjects.first.id;
    var mistakeType = MistakeType.conceptGap;
    final topicCtrl = TextEditingController();
    final noteCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('New Error Note'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: subjectId,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final s in subjects)
                    DropdownMenuItem(value: s.id, child: Text(s.name)),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => subjectId = v);
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<MistakeType>(
                initialValue: mistakeType,
                decoration: const InputDecoration(
                  labelText: 'Mistake type',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final m in MistakeType.values)
                    DropdownMenuItem(value: m, child: Text(m.name)),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => mistakeType = v);
                },
              ),
              const SizedBox(height: 8),
              TextField(
                controller: topicCtrl,
                decoration: const InputDecoration(
                  labelText: 'Topic',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: noteCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'What went wrong & fix',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (ok == true && topicCtrl.text.trim().isNotEmpty) {
      await ref.read(testRepositoryProvider).upsertErrorNote(
            id: const Uuid().v4(),
            subjectId: subjectId,
            topic: topicCtrl.text.trim(),
            mistakeType: mistakeType,
            note: noteCtrl.text.trim(),
          );
    }
  }

  Future<void> _showAddPriorityAlertDialog(BuildContext context) async {
    final titleCtrl = TextEditingController(text: 'SSC CGL Full Mock Test');
    var time = const TimeOfDay(hour: 9, minute: 0);
    var isAlarmMode = false;
    var everyDay = true;
    final selectedDays = <int>{DateTime.sunday};

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('New Priority Mock Alert'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Mock Test Title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.schedule),
                  title: Text(
                    'Time: ${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
                  ),
                  trailing: TextButton(
                    onPressed: () async {
                      final picked = await showTimePicker(
                        context: ctx,
                        initialTime: time,
                      );
                      if (picked != null) setState(() => time = picked);
                    },
                    child: const Text('Change'),
                  ),
                ),
                const SizedBox(height: 6),
                const Text('Notification Mode'),
                const SizedBox(height: 6),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('Ring'),
                      icon: Icon(Icons.notifications_active_outlined),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('Loud Alarm'),
                      icon: Icon(Icons.alarm),
                    ),
                  ],
                  selected: {isAlarmMode},
                  onSelectionChanged: (s) =>
                      setState(() => isAlarmMode = s.first),
                ),
                const SizedBox(height: 10),
                const Text('Repeat Schedule'),
                const SizedBox(height: 6),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text('Every Day')),
                    ButtonSegment(value: false, label: Text('Specific Days')),
                  ],
                  selected: {everyDay},
                  onSelectionChanged: (s) => setState(() => everyDay = s.first),
                ),
                if (!everyDay) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (var d = DateTime.monday; d <= DateTime.sunday; d++)
                        FilterChip(
                          label: Text(
                            const ['M', 'T', 'W', 'T', 'F', 'S', 'S'][d - 1],
                          ),
                          selected: selectedDays.contains(d),
                          onSelected: (sel) => setState(() {
                            if (sel) {
                              selectedDays.add(d);
                            } else if (selectedDays.length > 1) {
                              selectedDays.remove(d);
                            }
                          }),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (titleCtrl.text.trim().isEmpty) return;
                final notifSvc = ref.read(notificationServiceProvider);
                await notifSvc.requestPermissionIfNeeded();
                if (isAlarmMode) {
                  await notifSvc.requestExactAlarmsIfNeeded();
                }
                int? daysMask;
                if (!everyDay) {
                  var mask = 0;
                  for (final d in selectedDays) {
                    mask |= 1 << (d - 1);
                  }
                  daysMask = mask;
                }
                await ref
                    .read(doubtAndMockAlertRepositoryProvider)
                    .upsertPriorityMockAlert(
                      title: titleCtrl.text.trim(),
                      reminderMinutes: time.hour * 60 + time.minute,
                      daysMask: daysMask,
                      isAlarmMode: isAlarmMode,
                    );
                await notifSvc
                    .rebuildFromDatabase(ref.read(appDatabaseProvider));
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    titleCtrl.dispose();
  }
}
