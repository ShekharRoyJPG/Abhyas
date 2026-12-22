import 'package:material_ui/material_ui.dart';

import '../../../domain/engine/session_math.dart';
import '../../../domain/models/habit.dart';

/// Prompts for a numeric/measurement value (Section 7 & 17.2).
Future<double?> showNumericEntryDialog(
  BuildContext context, {
  required Habit habit,
  double? initialValue,
}) async {
  final controller = TextEditingController(
    text: initialValue != null && initialValue > 0
        ? initialValue.toStringAsFixed(
            initialValue.truncateToDouble() == initialValue ? 0 : 1,
          )
        : '',
  );
  final unitLabel = habit.unit?.isNotEmpty == true ? ' (${habit.unit})' : '';
  return showDialog<double>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text('${habit.name}$unitLabel'),
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: 'Value',
          hintText: 'Target: ${habit.targetValue}',
          border: const OutlineInputBorder(),
        ),
        onSubmitted: (raw) {
          final parsed = double.tryParse(raw.trim());
          if (parsed != null && parsed >= 0) {
            Navigator.of(ctx).pop(parsed);
          }
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final parsed = double.tryParse(controller.text.trim());
            if (parsed != null && parsed >= 0) {
              Navigator.of(ctx).pop(parsed);
            }
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
}

/// Prompts for a midnight-safe `HH:MM` time range + break minutes (17.2 & 17.7).
Future<({double netHours, String summary})?> showTimeRangeDialog(
  BuildContext context, {
  required Habit habit,
  required String anchorDateKey,
  required int rolloverHour,
}) async {
  final startCtrl = TextEditingController(text: '21:30');
  final endCtrl = TextEditingController(text: '23:30');
  final breakCtrl = TextEditingController(text: '0');
  String? errorText;

  return showDialog<({double netHours, String summary})>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text('${habit.name} — Time Range'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: startCtrl,
              decoration: const InputDecoration(
                labelText: 'Start (HH:MM)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: endCtrl,
              decoration: const InputDecoration(
                labelText: 'End (HH:MM)',
                border: OutlineInputBorder(),
              ),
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
            if (errorText != null) ...[
              const SizedBox(height: 8),
              Text(
                errorText!,
                style: TextStyle(color: Theme.of(ctx).colorScheme.error),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              try {
                final window = SessionMath.resolveMidnightSafeWindow(
                  anchorDateKey: anchorDateKey,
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
                final netHours = netSec / 3600.0;
                Navigator.of(ctx).pop((
                  netHours: netHours,
                  summary:
                      '${startCtrl.text.trim()}–${endCtrl.text.trim()} (${breakMin}m break)',
                ));
              } on FormatException catch (e) {
                setState(() => errorText = e.message);
              }
            },
            child: const Text('Log Session'),
          ),
        ],
      ),
    ),
  );
}

/// Prompts for optional check-in note and 1–5 mood (Section 2 & 7).
Future<({String? note, int? mood})?> showNoteAndMoodDialog(
  BuildContext context, {
  required String title,
  String? initialNote,
  int? initialMood,
}) async {
  final noteCtrl = TextEditingController(text: initialNote ?? '');
  int? mood = initialMood;

  return showDialog<({String? note, int? mood})>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: noteCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Note (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Mood (1–5)'),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var m = 1; m <= 5; m++)
                  ChoiceChip(
                    label: Text('$m'),
                    selected: mood == m,
                    onSelected: (sel) => setState(() => mood = sel ? m : null),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop((
              note: noteCtrl.text.trim().isEmpty ? null : noteCtrl.text.trim(),
              mood: mood,
            )),
            child: const Text('Save'),
          ),
        ],
      ),
    ),
  );
}

/// Prompts for text-mode check-in (Section 17.2).
Future<String?> showTextCheckInDialog(
  BuildContext context, {
  required Habit habit,
  String? initialText,
}) async {
  final ctrl = TextEditingController(text: initialText ?? '');
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(habit.name),
      content: TextField(
        controller: ctrl,
        autofocus: true,
        maxLines: 3,
        decoration: const InputDecoration(
          labelText: 'Entry',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()),
          child: const Text('Save'),
        ),
      ],
    ),
  );
}

/// Asks before switching an active running timer (Section 15).
Future<bool> showSwitchTimerDialog(
  BuildContext context, {
  required String runningHabitName,
  required String nextHabitName,
}) async {
  final res = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Switch active timer?'),
      content: Text(
        '"$runningHabitName" is currently running. Pause it and start "$nextHabitName"?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Keep current'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: const Text('Switch'),
        ),
      ],
    ),
  );
  return res ?? false;
}
