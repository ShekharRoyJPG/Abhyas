import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_keys.dart';
import '../../core/utils/exam_date_helper.dart';
import '../../data/db/database.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/schedule_engine.dart';
import '../../domain/engine/scoring_engine.dart';
import '../../domain/engine/stats_engine.dart';
import '../../domain/engine/streak_engine.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/habit.dart';

/// Metadata for every available dashboard widget.
const Map<String, String> kDashboardWidgetLabels = {
  'countdown': 'Exam Countdown',
  'habitPct': 'Habit Execution %',
  'dayNightHours': 'Day vs Night Hours',
  'gymSessions': 'Gym Sessions',
  'bestStreak': 'Best Streak',
  'mockAvg': 'Mock Average %',
  'insights': 'Rule-Based Insights',
  'scorecard': 'Monthly Scorecard',
  'pillarTable': 'Annual Pillar Table',
  'pacing': 'Goal Pacing & Projections',
};

class DashboardView extends ConsumerWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final habits = ref.watch(activeHabitsProvider).asData?.value ?? const [];
    final categories = ref.watch(categoriesProvider).asData?.value ?? const [];
    final allLogs = ref.watch(allLogsProvider).asData?.value ?? const [];
    final sessions = ref.watch(timeSessionsProvider).asData?.value ?? const [];
    final workouts = ref.watch(workoutsProvider).asData?.value ?? const [];
    final mocks = ref.watch(testAttemptsProvider).asData?.value ?? const [];
    final errors = ref.watch(errorNotesProvider).asData?.value ?? const [];
    final subjects = ref.watch(subjectsProvider).asData?.value ?? const [];
    final examGoal = ref.watch(primaryExamGoalProvider).asData?.value;

    final todayKey = DateKeys.todayKey(DateTime.now(), settings.dayRolloverHour);
    final todayDt = DateKeys.parse(todayKey);
    final monthPrefix = todayKey.substring(0, 7);

    final logsByHabit = <String, List<HabitLog>>{};
    for (final l in allLogs) {
      logsByHabit.putIfAbsent(l.habitId, () => []).add(l);
    }

    // Best streak across habits
    var bestStreak = 0;
    for (final h in habits) {
      final s = StreakEngine.compute(
        habit: h,
        logs: logsByHabit[h.id] ?? const [],
        todayKey: todayKey,
        globalRule: settings.streakRule,
        weekStartsOn: settings.weekStartsOn,
      );
      if (s.longestStreak > bestStreak) bestStreak = s.longestStreak;
    }

    // Monthly habit completion %
    var mDone = 0;
    var mSched = 0;
    for (final h in habits) {
      final st = StatsEngine.computeForHabit(
        habit: h,
        logs: logsByHabit[h.id] ?? const [],
        todayKey: todayKey,
        lastNDays: todayDt.day,
      );
      mDone += st.completedCount;
      mSched += st.scheduledCount;
    }
    final habitPct = mSched > 0 ? (mDone / mSched * 100).round() : 0;

    // Study hours this month
    final monthSessions =
        sessions.where((s) => s.dateKey.startsWith(monthPrefix)).toList();
    final dayHours = monthSessions
            .where((s) => s.blockTag == SessionBlockTag.day)
            .fold<int>(0, (sum, s) => sum + s.netSeconds) /
        3600.0;
    final nightHours = monthSessions
            .where((s) => s.blockTag == SessionBlockTag.night)
            .fold<int>(0, (sum, s) => sum + s.netSeconds) /
        3600.0;

    final monthWorkouts =
        workouts.where((w) => w.dateKey.startsWith(monthPrefix)).length;

    final mockAvg = mocks.isEmpty
        ? 0.0
        : mocks.map((m) => m.scorePercent).reduce((a, b) => a + b) /
            mocks.length;

    final daysToExam = examGoal == null
        ? null
        : ExamDateHelper.parse(examGoal.examDate).difference(todayDt).inDays;

    final layout = settings.dashboardLayout;

    // Split KPI chips vs wide cards while preserving user order
    final kpiIds = {
      'countdown',
      'habitPct',
      'dayNightHours',
      'gymSessions',
      'bestStreak',
      'mockAvg',
    };

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Executive Dashboard',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            TextButton.icon(
              onPressed: () => _openCustomizeDialog(context, ref, layout),
              icon: const Icon(Icons.dashboard_customize_outlined),
              label: const Text('Customize'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final id in layout.where(kpiIds.contains))
              _buildKpiCard(
                context,
                id: id,
                daysToExam: daysToExam,
                examName: examGoal?.examName,
                habitPct: habitPct,
                dayHours: dayHours,
                nightHours: nightHours,
                monthWorkouts: monthWorkouts,
                bestStreak: bestStreak,
                mockAvg: mockAvg,
              ),
          ],
        ),
        const SizedBox(height: 12),
        for (final id in layout.where((id) => !kpiIds.contains(id))) ...[
          _buildWideSection(
            context,
            id: id,
            todayKey: todayKey,
            todayDt: todayDt,
            habits: habits,
            categories: categories,
            logsByHabit: logsByHabit,
            sessions: sessions,
            workouts: workouts,
            errors: errors,
            subjects: subjects,
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildKpiCard(
    BuildContext context, {
    required String id,
    required int? daysToExam,
    required String? examName,
    required int habitPct,
    required double dayHours,
    required double nightHours,
    required int monthWorkouts,
    required int bestStreak,
    required double mockAvg,
  }) {
    final (title, value, icon) = switch (id) {
      'countdown' => (
          examName ?? 'Exam',
          daysToExam != null ? '${daysToExam}d' : 'Not set',
          Icons.flag_outlined,
        ),
      'habitPct' => ('Month Habits', '$habitPct%', Icons.check_circle_outline),
      'dayNightHours' => (
          'Day / Night',
          '${dayHours.toStringAsFixed(1)}h / ${nightHours.toStringAsFixed(1)}h',
          Icons.schedule,
        ),
      'gymSessions' => (
          'Gym (Month)',
          '$monthWorkouts',
          Icons.fitness_center_outlined,
        ),
      'bestStreak' => (
          'Best Streak',
          '${bestStreak}d',
          Icons.local_fire_department,
        ),
      'mockAvg' => (
          'Mock Avg',
          '${mockAvg.toStringAsFixed(1)}%',
          Icons.assignment_outlined,
        ),
      _ => (id, '-', Icons.widgets_outlined),
    };

    return SizedBox(
      width: 170,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 16, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.labelMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(value, style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWideSection(
    BuildContext context, {
    required String id,
    required String todayKey,
    required DateTime todayDt,
    required List<Habit> habits,
    required List<Category> categories,
    required Map<String, List<HabitLog>> logsByHabit,
    required List<TimeSessionRow> sessions,
    required List<WorkoutSessionRow> workouts,
    required List<ErrorNoteRow> errors,
    required List<SubjectRow> subjects,
  }) {
    switch (id) {
      case 'insights':
        return _InsightsCard(
          subjects: subjects,
          sessions: sessions,
          errors: errors,
        );
      case 'scorecard':
        return _MonthlyScorecardCard(
          year: todayDt.year,
          habits: habits,
          logsByHabit: logsByHabit,
          sessions: sessions,
          workouts: workouts,
          todayKey: todayKey,
        );
      case 'pillarTable':
        return _AnnualPillarTableCard(
          year: todayDt.year,
          todayDt: todayDt,
          todayKey: todayKey,
          categories: categories,
          habits: habits,
          logsByHabit: logsByHabit,
        );
      case 'pacing':
        return _PacingCard(
          todayDt: todayDt,
          subjects: subjects,
          sessions: sessions,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Future<void> _openCustomizeDialog(
    BuildContext context,
    WidgetRef ref,
    List<String> currentLayout,
  ) async {
    final active = [...currentLayout];
    final allIds = kDashboardWidgetLabels.keys.toList();
    // Ensure all IDs appear in reorderable list
    final ordered = [
      ...active,
      for (final id in allIds)
        if (!active.contains(id)) id,
    ];
    final enabled = active.toSet();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Customize Dashboard'),
          content: SizedBox(
            width: 380,
            height: 400,
            child: ReorderableListView.builder(
              itemCount: ordered.length,
              onReorderItem: (oldIndex, newIndex) {
                setState(() {
                  final item = ordered.removeAt(oldIndex);
                  ordered.insert(newIndex, item);
                });
              },
              itemBuilder: (_, i) {
                final id = ordered[i];
                return CheckboxListTile(
                  key: ValueKey(id),
                  title: Text(kDashboardWidgetLabels[id] ?? id),
                  value: enabled.contains(id),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        enabled.add(id);
                      } else {
                        enabled.remove(id);
                      }
                    });
                  },
                );
              },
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
      final next = [
        for (final id in ordered)
          if (enabled.contains(id)) id,
      ];
      await ref
          .read(settingsRepositoryProvider)
          .updateSettings(dashboardLayout: next);
    }
  }
}

class _InsightsCard extends StatelessWidget {
  const _InsightsCard({
    required this.subjects,
    required this.sessions,
    required this.errors,
  });

  final List<SubjectRow> subjects;
  final List<TimeSessionRow> sessions;
  final List<ErrorNoteRow> errors;

  @override
  Widget build(BuildContext context) {
    final unresolved = errors.where((e) => !e.resolved).toList();
    final mistakeCounts = <MistakeType, int>{};
    for (final e in unresolved) {
      mistakeCounts[e.mistakeType] = (mistakeCounts[e.mistakeType] ?? 0) + 1;
    }
    final topMistake = mistakeCounts.entries.isEmpty
        ? null
        : (mistakeCounts.entries.toList()
              ..sort((a, b) => b.value.compareTo(a.value)))
            .first;

    SubjectRow? weakestSubject;
    var lowestShare = double.infinity;
    for (final s in subjects) {
      if (s.annualHourGoal <= 0) continue;
      final hrs = sessions
              .where((t) => t.subjectId == s.id)
              .fold<int>(0, (sum, t) => sum + t.netSeconds) /
          3600.0;
      final share = hrs / s.annualHourGoal;
      if (share < lowestShare) {
        lowestShare = share;
        weakestSubject = s;
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rule-Based Insights',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text('Unresolved error notes: ${unresolved.length}'),
            if (topMistake != null)
              Text(
                'Most frequent mistake: ${topMistake.key.name} (${topMistake.value})',
              ),
            if (weakestSubject != null)
              Text(
                'Weakest subject vs goal: ${weakestSubject.name} (${(lowestShare * 100).toStringAsFixed(1)}%)',
              ),
          ],
        ),
      ),
    );
  }
}

class _MonthlyScorecardCard extends StatelessWidget {
  const _MonthlyScorecardCard({
    required this.year,
    required this.habits,
    required this.logsByHabit,
    required this.sessions,
    required this.workouts,
    required this.todayKey,
  });

  final int year;
  final List<Habit> habits;
  final Map<String, List<HabitLog>> logsByHabit;
  final List<TimeSessionRow> sessions;
  final List<WorkoutSessionRow> workouts;
  final String todayKey;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monthly Executive Scorecard ($year)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 16,
                columns: const [
                  DataColumn(label: Text('Month')),
                  DataColumn(label: Text('Day h')),
                  DataColumn(label: Text('Night h')),
                  DataColumn(label: Text('Gym')),
                ],
                rows: [
                  for (var m = 1; m <= 12; m++)
                    _buildMonthRow(m),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  DataRow _buildMonthRow(int m) {
    final prefix = '$year-${m.toString().padLeft(2, '0')}';
    final mSessions =
        sessions.where((s) => s.dateKey.startsWith(prefix)).toList();
    final dayH = mSessions
            .where((s) => s.blockTag == SessionBlockTag.day)
            .fold<int>(0, (sum, s) => sum + s.netSeconds) /
        3600.0;
    final nightH = mSessions
            .where((s) => s.blockTag == SessionBlockTag.night)
            .fold<int>(0, (sum, s) => sum + s.netSeconds) /
        3600.0;
    final gymCount =
        workouts.where((w) => w.dateKey.startsWith(prefix)).length;

    return DataRow(
      cells: [
        DataCell(Text(prefix)),
        DataCell(Text(dayH.toStringAsFixed(1))),
        DataCell(Text(nightH.toStringAsFixed(1))),
        DataCell(Text('$gymCount')),
      ],
    );
  }
}

class _AnnualPillarTableCard extends StatelessWidget {
  const _AnnualPillarTableCard({
    required this.year,
    required this.todayDt,
    required this.todayKey,
    required this.categories,
    required this.habits,
    required this.logsByHabit,
  });

  final int year;
  final DateTime todayDt;
  final String todayKey;
  final List<Category> categories;
  final List<Habit> habits;
  final Map<String, List<HabitLog>> logsByHabit;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();
    final dayOfYear = todayDt.difference(DateTime(year, 1, 1)).inDays + 1;
    final elapsedShare = dayOfYear / 365.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Annual Pillar Table ($year)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 16,
                columns: const [
                  DataColumn(label: Text('Pillar')),
                  DataColumn(label: Text('Done')),
                  DataColumn(label: Text('Goal')),
                  DataColumn(label: Text('Rate')),
                  DataColumn(label: Text('Status')),
                ],
                rows: [
                  for (final cat in categories)
                    _buildPillarRow(cat, elapsedShare),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  DataRow _buildPillarRow(Category cat, double elapsedShare) {
    final pillarHabits = habits.where((h) => h.categoryId == cat.id).toList();
    var done = 0;
    var goal = 0;
    for (final h in pillarHabits) {
      final rawMonthly = h.monthlyGoalDays ?? 30;
      goal += ScheduleEngine.annualGoalForMonthlyTarget(rawMonthly, year);
      final logs = logsByHabit[h.id] ?? const [];
      for (final l in logs) {
        if (l.dateKey.startsWith('$year-') &&
            ScheduleEngine.isLogComplete(h, l)) {
          done += 1;
        }
      }
    }
    final rate = goal > 0 ? done / goal : 0.0;
    final status = ScoringEngine.classifyPacing(
      achievedShare: rate,
      elapsedShare: elapsedShare,
    );

    return DataRow(
      cells: [
        DataCell(Text(cat.name)),
        DataCell(Text('$done')),
        DataCell(Text('$goal')),
        DataCell(Text('${(rate * 100).round()}%')),
        DataCell(Chip(label: Text(status.name))),
      ],
    );
  }
}

class _PacingCard extends StatelessWidget {
  const _PacingCard({
    required this.todayDt,
    required this.subjects,
    required this.sessions,
  });

  final DateTime todayDt;
  final List<SubjectRow> subjects;
  final List<TimeSessionRow> sessions;

  @override
  Widget build(BuildContext context) {
    if (subjects.isEmpty) return const SizedBox.shrink();
    final elapsedDays =
        todayDt.difference(DateTime(todayDt.year, 1, 1)).inDays + 1;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Subject Pacing & Projections',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final s in subjects) ...[
              Builder(
                builder: (_) {
                  final achieved = sessions
                          .where((t) => t.subjectId == s.id)
                          .fold<int>(0, (sum, t) => sum + t.netSeconds) /
                      3600.0;
                  final proj = StatsEngine.computePacing(
                    achieved: achieved,
                    goal: s.annualHourGoal,
                    elapsedDays: elapsedDays,
                    totalDays: 365,
                  );
                  return ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(s.name),
                    subtitle: Text(
                      '${achieved.toStringAsFixed(1)}h / ${s.annualHourGoal.round()}h · Req: ${proj.requiredDailyRate.toStringAsFixed(2)}h/d · Proj: ${proj.projectedTotal.toStringAsFixed(0)}h',
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
