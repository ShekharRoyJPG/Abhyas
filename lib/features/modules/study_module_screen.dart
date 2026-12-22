import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/utils/date_keys.dart';
import '../../data/db/database.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/session_math.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/enums.dart';

class StudyModuleScreen extends ConsumerWidget {
  const StudyModuleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final subjects = ref.watch(subjectsProvider).asData?.value ?? const [];
    final chapters = ref.watch(allChaptersProvider).asData?.value ?? const [];
    final sessions = ref.watch(timeSessionsProvider).asData?.value ?? const [];

    final dayHours = sessions
            .where((s) => s.blockTag == SessionBlockTag.day)
            .fold<int>(0, (sum, s) => sum + s.netSeconds) /
        3600.0;
    final nightHours = sessions
            .where((s) => s.blockTag == SessionBlockTag.night)
            .fold<int>(0, (sum, s) => sum + s.netSeconds) /
        3600.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Syllabus & Study'),
        actions: [
          TextButton.icon(
            onPressed: () =>
                _showLogSessionDialog(context, ref, subjects, settings.dayRolloverHour),
            icon: const Icon(Icons.timer_outlined),
            label: const Text('Log Session'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.schedule),
              title: Text(
                'Total Study: ${(dayHours + nightHours).toStringAsFixed(1)}h',
              ),
              subtitle: Text(
                'Day: ${dayHours.toStringAsFixed(1)}h · Night: ${nightHours.toStringAsFixed(1)}h',
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (subjects.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: FilledButton.icon(
                  onPressed: () => _showAddSubjectDialog(context, ref),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Subject'),
                ),
              ),
            )
          else
            for (final sub in subjects)
              _SubjectCard(
                subject: sub,
                chapters:
                    chapters.where((c) => c.subjectId == sub.id).toList(),
                hoursLogged: sessions
                        .where((s) => s.subjectId == sub.id)
                        .fold<int>(0, (sum, s) => sum + s.netSeconds) /
                    3600.0,
              ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSubjectDialog(context, ref),
        tooltip: 'Add Subject',
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _showAddSubjectDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final nameCtrl = TextEditingController();
    final annualCtrl = TextEditingController(text: '600');
    final monthlyCtrl = TextEditingController(text: '50');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Subject'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Subject name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: annualCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Annual hours goal',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: monthlyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Monthly hours goal',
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
      await ref.read(studyRepositoryProvider).upsertSubject(
            id: const Uuid().v4(),
            name: nameCtrl.text.trim(),
            colorValue: 0xFF3B82F6,
            annualHourGoal: double.tryParse(annualCtrl.text.trim()) ?? 0,
            monthlyHourGoal: double.tryParse(monthlyCtrl.text.trim()) ?? 0,
            sortOrder: DateTime.now().millisecondsSinceEpoch.toDouble(),
          );
    }
  }

  Future<void> _showLogSessionDialog(
    BuildContext context,
    WidgetRef ref,
    List<SubjectRow> subjects,
    int rolloverHour,
  ) async {
    final startCtrl = TextEditingController(text: '21:30');
    final endCtrl = TextEditingController(text: '01:45');
    final breakCtrl = TextEditingController(text: '15');
    final noteCtrl = TextEditingController();
    var tag = SessionBlockTag.night;
    String? subjectId = subjects.firstOrNull?.id;
    var dnd = true;
    String? err;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Log Study Session'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (subjects.isNotEmpty)
                  DropdownButtonFormField<String?>(
                    initialValue: subjectId,
                    decoration: const InputDecoration(
                      labelText: 'Subject',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      for (final s in subjects)
                        DropdownMenuItem(value: s.id, child: Text(s.name)),
                    ],
                    onChanged: (v) => setState(() => subjectId = v),
                  ),
                const SizedBox(height: 10),
                DropdownButtonFormField<SessionBlockTag>(
                  initialValue: tag,
                  decoration: const InputDecoration(
                    labelText: 'Block tag',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final t in SessionBlockTag.values)
                      DropdownMenuItem(value: t, child: Text(t.name)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => tag = v);
                  },
                ),
                const SizedBox(height: 10),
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
                const SizedBox(height: 10),
                TextField(
                  controller: breakCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Break (minutes)',
                    border: OutlineInputBorder(),
                  ),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('DND / Phone outside room'),
                  value: dnd,
                  onChanged: (v) => setState(() => dnd = v ?? false),
                ),
                if (err != null)
                  Text(err!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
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
                try {
                  final anchor =
                      DateKeys.todayKey(DateTime.now(), rolloverHour);
                  final window = SessionMath.resolveMidnightSafeWindow(
                    anchorDateKey: anchor,
                    startHhMm: startCtrl.text,
                    endHhMm: endCtrl.text,
                    rolloverHour: rolloverHour,
                  );
                  final breakMin = int.tryParse(breakCtrl.text.trim()) ?? 0;
                  final netSec = SessionMath.computeNetSeconds(
                    startAt: window.startAt,
                    endAt: window.endAt,
                    breakMinutes: breakMin,
                  );
                  await ref.read(studyRepositoryProvider).logTimeSession(
                        id: const Uuid().v4(),
                        dateKey: window.logicalDateKey,
                        startAt: window.startAt,
                        endAt: window.endAt,
                        breakMinutes: breakMin,
                        netSeconds: netSec,
                        subjectId: subjectId,
                        blockTag: tag,
                        dnd: dnd,
                        note: noteCtrl.text.trim().isEmpty
                            ? null
                            : noteCtrl.text.trim(),
                      );
                  if (ctx.mounted) Navigator.of(ctx).pop();
                } on FormatException catch (e) {
                  setState(() => err = e.message);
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

class _SubjectCard extends ConsumerWidget {
  const _SubjectCard({
    required this.subject,
    required this.chapters,
    required this.hoursLogged,
  });

  final SubjectRow subject;
  final List<ChapterRow> chapters;
  final double hoursLogged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doneCount = chapters
        .where(
          (c) =>
              c.status == ChapterStatus.done ||
              c.status == ChapterStatus.revised ||
              c.status == ChapterStatus.mastered,
        )
        .length;
    final pct = chapters.isEmpty ? 0.0 : doneCount / chapters.length;

    return Card(
      child: ExpansionTile(
        title: Text(subject.name),
        subtitle: Text(
          'Syllabus: $doneCount/${chapters.length} (${(pct * 100).round()}%) · ${hoursLogged.toStringAsFixed(1)}h / ${subject.annualHourGoal.round()}h',
        ),
        children: [
          for (final ch in chapters)
            ListTile(
              dense: true,
              title: Text(ch.name),
              trailing: DropdownButton<ChapterStatus>(
                value: ch.status,
                underline: const SizedBox.shrink(),
                items: [
                  for (final s in ChapterStatus.values)
                    DropdownMenuItem(value: s, child: Text(s.name)),
                ],
                onChanged: (next) {
                  if (next == null) return;
                  ref.read(studyRepositoryProvider).upsertChapter(
                        id: ch.id,
                        subjectId: ch.subjectId,
                        name: ch.name,
                        status: next,
                        sortOrder: ch.sortOrder,
                      );
                },
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextButton.icon(
              onPressed: () => _addChapter(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Add Chapter'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _addChapter(BuildContext context, WidgetRef ref) async {
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Add Chapter to ${subject.name}'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Chapter name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (ok == true && ctrl.text.trim().isNotEmpty) {
      await ref.read(studyRepositoryProvider).upsertChapter(
            id: const Uuid().v4(),
            subjectId: subject.id,
            name: ctrl.text.trim(),
            sortOrder: DateTime.now().millisecondsSinceEpoch.toDouble(),
          );
    }
  }
}
