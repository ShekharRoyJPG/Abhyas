import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_keys.dart';
import '../../core/utils/exam_date_helper.dart';
import '../../data/db/database.dart';
import '../../data/repositories/repositories_provider.dart';

Future<void> showExamGoalEditorDialog(
  BuildContext context,
  WidgetRef ref,
  ExamGoalRow? existing,
) async {
  final initialRaw = existing?.examDate ?? '2027-05-15';
  var isEstimatedMonth = ExamDateHelper.isMonthEstimate(initialRaw);
  var selectedDate = ExamDateHelper.parse(initialRaw);
  var estYear = selectedDate.year;
  var estMonth = selectedDate.month;

  final nameCtrl =
      TextEditingController(text: existing?.examName ?? 'SSC CGL 2027');
  final dailyCtrl = TextEditingController(
    text: (existing?.dailyStudyHoursGoal ?? 8.0).toString(),
  );
  final nightCtrl = TextEditingController(
    text: (existing?.nightStudyHoursGoal ?? 3.5).toString(),
  );

  final currentYear = DateTime.now().year;
  final years = [
    for (var y = currentYear; y <= currentYear + 6; y++) y,
  ];
  if (!years.contains(estYear)) years.insert(0, estYear);

  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setDialogState) => AlertDialog(
        title: const Text('Exam Goal & Date'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Exam name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: false,
                    label: Text('Exact Date'),
                    icon: Icon(Icons.calendar_today_outlined, size: 16),
                  ),
                  ButtonSegment(
                    value: true,
                    label: Text('Est. Month'),
                    icon: Icon(Icons.date_range_outlined, size: 16),
                  ),
                ],
                selected: {isEstimatedMonth},
                onSelectionChanged: (sel) => setDialogState(() {
                  isEstimatedMonth = sel.first;
                }),
              ),
              const SizedBox(height: 12),
              if (!isEstimatedMonth)
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: selectedDate,
                      firstDate: DateTime(currentYear - 1),
                      lastDate: DateTime(currentYear + 7, 12, 31),
                    );
                    if (picked != null) {
                      setDialogState(() {
                        selectedDate = picked;
                        estYear = picked.year;
                        estMonth = picked.month;
                      });
                    }
                  },
                  icon: const Icon(Icons.event_outlined),
                  label: Text(
                    DateFormat('EEEE, d MMM yyyy').format(selectedDate),
                  ),
                )
              else
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: DropdownButtonFormField<int>(
                        initialValue: estMonth,
                        decoration: const InputDecoration(
                          labelText: 'Month',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (var m = 1; m <= 12; m++)
                            DropdownMenuItem(
                              value: m,
                              child: Text(
                                DateFormat('MMMM').format(DateTime(2026, m, 1)),
                              ),
                            ),
                        ],
                        onChanged: (v) {
                          if (v != null) {
                            setDialogState(() => estMonth = v);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<int>(
                        initialValue: estYear,
                        decoration: const InputDecoration(
                          labelText: 'Year',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final y in years)
                            DropdownMenuItem(
                              value: y,
                              child: Text('$y'),
                            ),
                        ],
                        onChanged: (v) {
                          if (v != null) {
                            setDialogState(() => estYear = v);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 12),
              TextField(
                controller: dailyCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Daily study hours goal',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: nightCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Night study hours goal',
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
    ),
  );

  if (ok == true && nameCtrl.text.trim().isNotEmpty) {
    final examDateStr = isEstimatedMonth
        ? '${estYear.toString().padLeft(4, '0')}-${estMonth.toString().padLeft(2, '0')}'
        : DateKeys.format(selectedDate);
    await ref.read(plannerRepositoryProvider).upsertExamGoal(
          id: existing?.id ?? 'primary-exam',
          examName: nameCtrl.text.trim(),
          examDate: examDateStr,
          dailyStudyHoursGoal: double.tryParse(dailyCtrl.text.trim()) ?? 8.0,
          nightStudyHoursGoal: double.tryParse(nightCtrl.text.trim()) ?? 3.5,
        );
  }
  nameCtrl.dispose();
  dailyCtrl.dispose();
  nightCtrl.dispose();
}
