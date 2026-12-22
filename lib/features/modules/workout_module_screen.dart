import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/utils/date_keys.dart';
import '../../data/db/database.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/session_math.dart';
import '../../domain/models/app_settings.dart';

class WorkoutModuleScreen extends ConsumerWidget {
  const WorkoutModuleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final exercises = ref.watch(exercisesProvider).asData?.value ?? const [];
    final workouts = ref.watch(workoutsProvider).asData?.value ?? const [];
    final allSets = ref.watch(allSetsProvider).asData?.value ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gym & Progressive Overload'),
        actions: [
          TextButton.icon(
            onPressed: () => _showAddExerciseDialog(context, ref),
            icon: const Icon(Icons.add),
            label: const Text('Lift'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Big Lifts (Epley 1RM)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (exercises.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No exercises added yet. Tap + Lift to add one.'),
              ),
            )
          else
            for (final ex in exercises)
              _ExerciseProgressCard(
                exercise: ex,
                sets: allSets.where((s) => s.exerciseId == ex.id).toList(),
              ),
          const SizedBox(height: 16),
          Text(
            'Recent Workouts (${workouts.length})',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final w in workouts.take(20))
            Card(
              child: ListTile(
                title: Text('${w.splitKey} · ${w.dateKey}'),
                subtitle: Text(
                  '${w.durationMinutes} min${w.energy != null ? ' · Energy ${w.energy}/5' : ''}${w.notes != null ? '\n${w.notes}' : ''}',
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showLogWorkoutDialog(
          context,
          ref,
          exercises,
          DateKeys.todayKey(DateTime.now(), settings.dayRolloverHour),
        ),
        icon: const Icon(Icons.fitness_center),
        label: const Text('Log Workout'),
      ),
    );
  }

  Future<void> _showAddExerciseDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final nameCtrl = TextEditingController();
    final startCtrl = TextEditingController(text: '60');
    final goalCtrl = TextEditingController(text: '100');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Lift'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Exercise name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: startCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Start kg',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: goalCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Goal 1RM (kg)',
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
      await ref.read(workoutRepositoryProvider).upsertExercise(
            id: const Uuid().v4(),
            name: nameCtrl.text.trim(),
            startKg: double.tryParse(startCtrl.text.trim()) ?? 0,
            goal1Rm: double.tryParse(goalCtrl.text.trim()) ?? 0,
            sortOrder: DateTime.now().millisecondsSinceEpoch.toDouble(),
          );
    }
  }

  Future<void> _showLogWorkoutDialog(
    BuildContext context,
    WidgetRef ref,
    List<ExerciseRow> exercises,
    String todayKey,
  ) async {
    final splitCtrl = TextEditingController(text: 'Push');
    final durationCtrl = TextEditingController(text: '60');
    final weightCtrl = TextEditingController(text: '75');
    final repsCtrl = TextEditingController(text: '5');
    final notesCtrl = TextEditingController();
    String? selectedExerciseId = exercises.firstOrNull?.id;
    int energy = 4;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Log Workout'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: splitCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Split (e.g. Push, Pull, Legs)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: durationCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Duration (minutes)',
                    border: OutlineInputBorder(),
                  ),
                ),
                if (exercises.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String?>(
                    initialValue: selectedExerciseId,
                    decoration: const InputDecoration(
                      labelText: 'Top Lift Set',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      for (final ex in exercises)
                        DropdownMenuItem(value: ex.id, child: Text(ex.name)),
                    ],
                    onChanged: (v) => setState(() => selectedExerciseId = v),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: weightCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Weight (kg)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: repsCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Reps',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Energy'),
                    DropdownButton<int>(
                      value: energy,
                      items: [
                        for (var i = 1; i <= 5; i++)
                          DropdownMenuItem(value: i, child: Text('$i/5')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => energy = v);
                      },
                    ),
                  ],
                ),
                TextField(
                  controller: notesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'PR / Notes',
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

    if (ok == true) {
      final sets =
          <({String id, String exerciseId, double weightKg, int reps})>[];
      if (selectedExerciseId != null) {
        final w = double.tryParse(weightCtrl.text.trim()) ?? 0;
        final r = int.tryParse(repsCtrl.text.trim()) ?? 0;
        if (w > 0 && r > 0) {
          sets.add((
            id: const Uuid().v4(),
            exerciseId: selectedExerciseId!,
            weightKg: w,
            reps: r,
          ));
        }
      }

      await ref.read(workoutRepositoryProvider).logWorkoutWithSets(
            sessionId: const Uuid().v4(),
            dateKey: todayKey,
            splitKey: splitCtrl.text.trim().isEmpty
                ? 'Workout'
                : splitCtrl.text.trim(),
            durationMinutes: int.tryParse(durationCtrl.text.trim()) ?? 60,
            energy: energy,
            notes: notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
            sets: sets,
          );
    }
  }
}

class _ExerciseProgressCard extends StatelessWidget {
  const _ExerciseProgressCard({
    required this.exercise,
    required this.sets,
  });

  final ExerciseRow exercise;
  final List<SetEntryRow> sets;

  @override
  Widget build(BuildContext context) {
    var best1Rm = exercise.startKg;
    for (final s in sets) {
      final est = SessionMath.epley1Rm(weightKg: s.weightKg, reps: s.reps);
      if (est > best1Rm) best1Rm = est;
    }

    final span = exercise.goal1Rm - exercise.startKg;
    final progress = span > 0
        ? ((best1Rm - exercise.startKg) / span).clamp(0.0, 1.0)
        : (best1Rm >= exercise.goal1Rm ? 1.0 : 0.0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  exercise.name,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(
                  'Est 1RM: ${best1Rm.toStringAsFixed(1)} kg / ${exercise.goal1Rm.toStringAsFixed(0)} kg',
                ),
              ],
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      ),
    );
  }
}
