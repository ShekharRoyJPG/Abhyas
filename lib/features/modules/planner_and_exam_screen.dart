import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/utils/exam_date_helper.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/session_math.dart';
import 'exam_goal_dialog.dart';

class PlannerAndExamScreen extends ConsumerWidget {
  const PlannerAndExamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goal = ref.watch(primaryExamGoalProvider).asData?.value;
    final phases = ref.watch(examPhasesProvider).asData?.value ?? const [];
    final blocks = ref.watch(timeBlocksProvider).asData?.value ?? const [];

    final daysRemaining = goal == null
        ? null
        : ExamDateHelper.parse(goal.examDate)
            .difference(DateTime.now())
            .inDays;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Planner & Exam Goal'),
        actions: [
          TextButton.icon(
            onPressed: () => showExamGoalEditorDialog(context, ref, goal),
            icon: const Icon(Icons.flag_outlined),
            label: Text(goal == null ? 'Set Exam' : 'Edit Exam'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (goal != null)
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: ListTile(
                onTap: () => showExamGoalEditorDialog(context, ref, goal),
                leading: const Icon(Icons.event),
                title: Text(goal.examName),
                subtitle: Text(
                  'Target: ${ExamDateHelper.formatDisplay(goal.examDate)} · Daily: ${goal.dailyStudyHoursGoal}h · Night: ${goal.nightStudyHoursGoal}h',
                ),
                trailing: Chip(
                  label: Text(
                    daysRemaining! >= 0
                        ? '$daysRemaining d left'
                        : 'Passed',
                  ),
                ),
              ),
            ),
          if (goal != null) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Preparation Phases',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton.icon(
                  onPressed: () => _addPhase(context, ref, goal.id),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Phase'),
                ),
              ],
            ),
            if (phases.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('No phases configured yet.'),
                ),
              )
            else
              for (final p in phases)
                Card(
                  child: ListTile(
                    title: Text(p.name),
                    subtitle: Text('${p.startDate} → ${p.endDate}'),
                  ),
                ),
          ],
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Time-Block Blueprint',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              TextButton.icon(
                onPressed: () => _addTimeBlock(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Add Block'),
              ),
            ],
          ),
          if (blocks.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No time blocks yet. Add your daily schedule blocks.'),
              ),
            )
          else
            for (final b in blocks)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.schedule),
                  title: Text(b.title),
                  subtitle: Text(
                    '${_fmtMin(b.startMinutes)} – ${_fmtMin(b.endMinutes)}${b.endMinutes < b.startMinutes ? ' (+1d)' : ''}${b.ruleText != null ? ' · ${b.ruleText}' : ''}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () =>
                        ref.read(plannerRepositoryProvider).softDeleteTimeBlock(b.id),
                  ),
                ),
              ),
        ],
      ),
    );
  }

  static String _fmtMin(int totalMinutes) {
    final h = (totalMinutes ~/ 60).toString().padLeft(2, '0');
    final m = (totalMinutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _addPhase(
    BuildContext context,
    WidgetRef ref,
    String examGoalId,
  ) async {
    final nameCtrl = TextEditingController(text: 'Foundation');
    final startCtrl = TextEditingController(text: '2027-01-01');
    final endCtrl = TextEditingController(text: '2027-02-28');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Phase'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Phase name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: startCtrl,
              decoration: const InputDecoration(
                labelText: 'Start (yyyy-MM-dd)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: endCtrl,
              decoration: const InputDecoration(
                labelText: 'End (yyyy-MM-dd)',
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
    );

    if (ok == true && nameCtrl.text.trim().isNotEmpty) {
      await ref.read(plannerRepositoryProvider).upsertPhase(
            id: const Uuid().v4(),
            examGoalId: examGoalId,
            name: nameCtrl.text.trim(),
            startDate: startCtrl.text.trim(),
            endDate: endCtrl.text.trim(),
          );
    }
  }

  Future<void> _addTimeBlock(BuildContext context, WidgetRef ref) async {
    final titleCtrl = TextEditingController();
    final startCtrl = TextEditingController(text: '21:30');
    final endCtrl = TextEditingController(text: '23:30');
    final ruleCtrl = TextEditingController();
    String? err;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('New Time Block'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: startCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Start (HH:MM)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: endCtrl,
                      decoration: const InputDecoration(
                        labelText: 'End (HH:MM)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: ruleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Rule / Note (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              if (err != null) ...[
                const SizedBox(height: 8),
                Text(err!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                try {
                  final s = SessionMath.parseTimeOfDay(startCtrl.text);
                  final e = SessionMath.parseTimeOfDay(endCtrl.text);
                  final startMin = s.hour * 60 + s.minute;
                  final endMin = e.hour * 60 + e.minute;
                  await ref.read(plannerRepositoryProvider).upsertTimeBlock(
                        id: const Uuid().v4(),
                        startMinutes: startMin,
                        endMinutes: endMin,
                        title: titleCtrl.text.trim().isEmpty
                            ? 'Study Block'
                            : titleCtrl.text.trim(),
                        ruleText: ruleCtrl.text.trim().isEmpty
                            ? null
                            : ruleCtrl.text.trim(),
                        sortOrder: startMin.toDouble(),
                      );
                  if (ctx.mounted) Navigator.of(ctx).pop();
                } on FormatException catch (ex) {
                  setState(() => err = ex.message);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
