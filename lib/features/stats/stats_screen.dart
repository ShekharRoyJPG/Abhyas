import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_keys.dart';
import '../../data/db/database.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/schedule_engine.dart';
import '../../domain/engine/scoring_engine.dart';
import '../../domain/engine/stats_engine.dart';
import '../../domain/engine/streak_engine.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/habit.dart';
import '../../shared/widgets/cosmic_ui.dart';
import '../../shared/widgets/habit_icons.dart';
import '../../shared/widgets/heatmap.dart';
import '../habit_detail/habit_detail_screen.dart';
import 'dashboard_view.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  int? _rangeDays = 30;
  bool _showDashboard = false;

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final habits = ref.watch(activeHabitsProvider).asData?.value ?? const [];
    final categories = ref.watch(categoriesProvider).asData?.value ?? const [];
    final allLogs = ref.watch(allLogsProvider).asData?.value ?? const [];

    final todayKey = DateKeys.todayKey(DateTime.now(), settings.dayRolloverHour);
    final categoriesById = {for (final c in categories) c.id: c};

    final logsByHabitAndDate = <String, Map<String, HabitLog>>{};
    final logsByHabit = <String, List<HabitLog>>{};
    final logsByDateAndHabit = <String, Map<String, HabitLog>>{};
    for (final l in allLogs) {
      logsByHabitAndDate.putIfAbsent(l.habitId, () => {})[l.dateKey] = l;
      logsByHabit.putIfAbsent(l.habitId, () => []).add(l);
      logsByDateAndHabit.putIfAbsent(l.dateKey, () => {})[l.habitId] = l;
    }

    final heatmapStart = DateKeys.addDays(todayKey, -364);
    final heatmapValues = StatsEngine.globalHeatmapIntensity(
      habits: habits,
      logsByHabitAndDate: logsByHabitAndDate,
      startKey: heatmapStart,
      endKey: todayKey,
      todayKey: todayKey,
    );

    final todayScore = ScoringEngine.dailyExecutionScore(
      habits: habits,
      categoriesById: categoriesById,
      logsByHabitId: logsByDateAndHabit[todayKey] ?? const {},
      dateKey: todayKey,
      todayKey: todayKey,
      partialCredit: settings.partialCreditScoring,
    );

    // Per-habit stats & streaks
    final habitEntries = [
      for (final h in habits)
        (
          habit: h,
          stats: StatsEngine.computeForHabit(
            habit: h,
            logs: logsByHabit[h.id] ?? const [],
            todayKey: todayKey,
            lastNDays: _rangeDays,
          ),
          streak: StreakEngine.compute(
            habit: h,
            logs: logsByHabit[h.id] ?? const [],
            todayKey: todayKey,
            globalRule: settings.streakRule,
            weekStartsOn: settings.weekStartsOn,
          ),
        ),
    ];

    final leaderboard = [...habitEntries]
      ..sort((a, b) => b.streak.currentStreak.compareTo(a.streak.currentStreak));

    final maxCurrentStreak = habitEntries.isEmpty
        ? 0
        : habitEntries
            .map((e) => e.streak.currentStreak)
            .reduce((a, b) => a > b ? a : b);
    final maxLongestStreak = habitEntries.isEmpty
        ? 0
        : habitEntries
            .map((e) => e.streak.longestStreak)
            .reduce((a, b) => a > b ? a : b);
    final totalDoneInRange =
        habitEntries.fold<int>(0, (sum, e) => sum + e.stats.completedCount);
    final totalScheduledInRange =
        habitEntries.fold<int>(0, (sum, e) => sum + e.stats.scheduledCount);
    final overallRate = totalScheduledInRange == 0
        ? 0.0
        : (totalDoneInRange / totalScheduledInRange).clamp(0.0, 1.0);
    final sparklineValues = [
      for (var offset = -6; offset <= 0; offset++)
        heatmapValues[DateKeys.addDays(todayKey, offset)] ?? 0.0,
    ];

    // Weekly review calculations (last 7 days)
    final weeklyReview = _computeWeeklyReview(
      habits: habits,
      logsByHabitAndDate: logsByHabitAndDate,
      logsByHabit: logsByHabit,
      todayKey: todayKey,
      settings: settings,
    );

    final weekPeriodKey = _isoWeekKey(todayKey);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    Icon(Icons.trending_up_rounded, color: scheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Stats & Insights',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SegmentedButton<bool>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: false, label: Text('Analytics')),
                        ButtonSegment(value: true, label: Text('Dashboard')),
                      ],
                      selected: {_showDashboard},
                      onSelectionChanged: (s) =>
                          setState(() => _showDashboard = s.first),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _showDashboard
                    ? const DashboardView()
                    : (habits.isEmpty
                        ? const Center(
                            child: Text(
                              'Create habits and log check-ins to see analytics.',
                            ),
                          )
                        : SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                              Wrap(
                                spacing: 8,
                                children: [
                                  for (final opt in const [
                                    (label: '7d', days: 7),
                                    (label: '30d', days: 30),
                                    (label: '90d', days: 90),
                                    (label: '365d', days: 365),
                                    (label: 'All', days: null),
                                  ])
                                    ChoiceChip(
                                      label: Text(opt.label),
                                      selected: _rangeDays == opt.days,
                                      onSelected: (_) => setState(
                                        () => _rangeDays = opt.days,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              GlassCard(
                                glow: true,
                                child: Row(
                                  children: [
                                    const Text(
                                      '🏆',
                                      style: TextStyle(fontSize: 28),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Today Execution Score',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color:
                                                      scheme.onSurfaceVariant,
                                                ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            '${(todayScore * 100).round()}%',
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 110,
                                      height: 44,
                                      child: CustomPaint(
                                        painter: MiniSparklinePainter(
                                          values: sparklineValues,
                                          color: scheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Your Progress',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              GlassCard(
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 74,
                                      height: 74,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          SizedBox(
                                            width: 74,
                                            height: 74,
                                            child: CircularProgressIndicator(
                                              value: overallRate,
                                              strokeWidth: 8,
                                              strokeCap: StrokeCap.round,
                                              backgroundColor: scheme.primary
                                                  .withValues(alpha: 0.18),
                                            ),
                                          ),
                                          Text(
                                            '${(overallRate * 100).round()}%',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Overall Completion',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color:
                                                      scheme.onSurfaceVariant,
                                                ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '$totalDoneInRange / $totalScheduledInRange',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                ),
                                          ),
                                          const SizedBox(height: 8),
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                            child: LinearProgressIndicator(
                                              value: overallRate,
                                              minHeight: 6,
                                              backgroundColor: Colors.white
                                                  .withValues(alpha: 0.08),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: _MiniStatCard(
                                      emoji: '🔥',
                                      label: 'Current\nStreak',
                                      value: '$maxCurrentStreak d',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _MiniStatCard(
                                      emoji: '🏆',
                                      label: 'Longest\nStreak',
                                      value: '$maxLongestStreak d',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _MiniStatCard(
                                      emoji: '📅',
                                      label: 'Best\nDay',
                                      value: weeklyReview.bestDay == null
                                          ? '—'
                                          : '${weeklyReview.bestDayPercent}%',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _MiniStatCard(
                                      emoji: '⭐',
                                      label: 'Avg.\nDaily',
                                      value: '${(overallRate * 100).round()}%',
                                    ),
                                  ),
                                ],
                              ),
                              if (categories.isNotEmpty) ...[
                                const SizedBox(height: 16),
                                Text(
                                  'Pillar Performance',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 8),
                                GlassCard(
                                  child: Column(
                                    children: [
                                      for (final cat in categories)
                                        _PillarRow(
                                          category: cat,
                                          entries: habitEntries
                                              .where((e) =>
                                                  e.habit.categoryId == cat.id)
                                              .toList(),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                              const SizedBox(height: 16),
                              Text(
                                'Global Heatmap',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              GlassCard(
                                padding: const EdgeInsets.all(12),
                                child: ContributionHeatmap(
                                  valuesByDate: heatmapValues,
                                  endDateKey: todayKey,
                                  baseColor: scheme.primary,
                                  weekStartsOn: settings.weekStartsOn,
                                ),
                              ),
                              const SizedBox(height: 16),
                              _WeeklyReviewCard(
                                summary: weeklyReview,
                                periodKey: weekPeriodKey,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Streak Leaderboard',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              for (final entry in leaderboard.take(10))
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: GlassCard(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 10,
                                    ),
                                    onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => HabitDetailScreen(
                                          habitId: entry.habit.id,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        HabitIconBadge(
                                          iconKey: entry.habit.iconKey,
                                          color: Color(entry.habit.colorValue),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                entry.habit.name,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                              ),
                                              Text(
                                                'Rate: ${(entry.stats.completionRate * 100).round()}% · Best: ${entry.streak.longestStreak}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: scheme
                                                          .onSurfaceVariant,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          '${entry.streak.currentStreak}d',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                                color: scheme.primary,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        )),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _WeeklyReviewSummary _computeWeeklyReview({
    required List<Habit> habits,
    required Map<String, Map<String, HabitLog>> logsByHabitAndDate,
    required Map<String, List<HabitLog>> logsByHabit,
    required String todayKey,
    required AppSettings settings,
  }) {
    String? bestDay;
    var bestRate = -1.0;

    for (var offset = -6; offset <= 0; offset++) {
      final dk = DateKeys.addDays(todayKey, offset);
      var scheduled = 0;
      var done = 0;
      for (final h in habits) {
        final state = ScheduleEngine.evaluateDay(
          habit: h,
          dateKey: dk,
          todayKey: todayKey,
          log: logsByHabitAndDate[h.id]?[dk],
        );
        if (!state.isNeutral && state != DayState.future) {
          scheduled += 1;
          if (state.countsAsDoneForStreak) done += 1;
        }
      }
      final rate = scheduled > 0 ? done / scheduled : 0.0;
      if (rate > bestRate) {
        bestRate = rate;
        bestDay = dk;
      }
    }

    String? mostSkippedName;
    var maxSkips = 0;
    final atRisk = <String>[];

    for (final h in habits) {
      var skips = 0;
      for (var offset = -6; offset <= 0; offset++) {
        final dk = DateKeys.addDays(todayKey, offset);
        if (logsByHabitAndDate[h.id]?[dk]?.status == LogStatus.skipped) {
          skips += 1;
        }
      }
      if (skips > maxSkips) {
        maxSkips = skips;
        mostSkippedName = h.name;
      }

      final streak = StreakEngine.compute(
        habit: h,
        logs: logsByHabit[h.id] ?? const [],
        todayKey: todayKey,
        globalRule: settings.streakRule,
        weekStartsOn: settings.weekStartsOn,
      );
      final todayState = ScheduleEngine.evaluateDay(
        habit: h,
        dateKey: todayKey,
        todayKey: todayKey,
        log: logsByHabitAndDate[h.id]?[todayKey],
      );
      if (streak.currentStreak >= 1 &&
          !todayState.countsAsDoneForStreak &&
          !todayState.isNeutral) {
        atRisk.add(h.name);
      }
    }

    return _WeeklyReviewSummary(
      bestDay: bestDay,
      bestDayPercent: bestRate < 0 ? 0 : (bestRate * 100).round(),
      mostSkippedHabit: mostSkippedName,
      atRiskHabits: atRisk,
    );
  }

  static String _isoWeekKey(String dateKey) {
    final dt = DateKeys.parse(dateKey);
    final jan1 = DateTime(dt.year, 1, 1);
    final dayOfYear = dt.difference(jan1).inDays + 1;
    final week = ((dayOfYear - dt.weekday + 10) / 7).floor().clamp(1, 53);
    return '${dt.year}-W${week.toString().padLeft(2, '0')}';
  }
}

class _WeeklyReviewSummary {
  const _WeeklyReviewSummary({
    required this.bestDay,
    required this.bestDayPercent,
    required this.mostSkippedHabit,
    required this.atRiskHabits,
  });

  final String? bestDay;
  final int bestDayPercent;
  final String? mostSkippedHabit;
  final List<String> atRiskHabits;
}

class _WeeklyReviewCard extends ConsumerWidget {
  const _WeeklyReviewCard({
    required this.summary,
    required this.periodKey,
  });

  final _WeeklyReviewSummary summary;
  final String periodKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reviewAsync = ref.watch(
      _periodReviewProvider((type: ReviewPeriodType.weekly, key: periodKey)),
    );
    final saved = reviewAsync.asData?.value;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Weekly Review ($periodKey)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton.icon(
                  onPressed: () => _editReviewNote(context, ref, saved),
                  icon: const Icon(Icons.edit_note),
                  label: Text(saved == null ? 'Add Note' : 'Edit Note'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (summary.bestDay != null)
              Text('Best day: ${summary.bestDay} (${summary.bestDayPercent}%)'),
            if (summary.mostSkippedHabit != null)
              Text('Most skipped: ${summary.mostSkippedHabit}'),
            if (summary.atRiskHabits.isNotEmpty)
              Text('At risk today: ${summary.atRiskHabits.join(', ')}'),
            if (saved != null &&
                ((saved.wins?.isNotEmpty ?? false) ||
                    (saved.nextFocus?.isNotEmpty ?? false))) ...[
              const Divider(height: 16),
              if (saved.wins?.isNotEmpty ?? false) Text('Wins: ${saved.wins}'),
              if (saved.leaks?.isNotEmpty ?? false)
                Text('Leaks: ${saved.leaks}'),
              if (saved.nextFocus?.isNotEmpty ?? false)
                Text('Next focus: ${saved.nextFocus}'),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _editReviewNote(
    BuildContext context,
    WidgetRef ref,
    PeriodReviewRow? existing,
  ) async {
    final winsCtrl = TextEditingController(text: existing?.wins ?? '');
    final leaksCtrl = TextEditingController(text: existing?.leaks ?? '');
    final focusCtrl = TextEditingController(text: existing?.nextFocus ?? '');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Weekly Review ($periodKey)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: winsCtrl,
              decoration: const InputDecoration(
                labelText: 'Wins',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: leaksCtrl,
              decoration: const InputDecoration(
                labelText: 'Leaks / Friction',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: focusCtrl,
              decoration: const InputDecoration(
                labelText: 'Next Focus',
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

    if (ok == true) {
      await ref.read(periodReviewRepositoryProvider).saveReview(
            type: ReviewPeriodType.weekly,
            periodKey: periodKey,
            wins: winsCtrl.text.trim(),
            leaks: leaksCtrl.text.trim(),
            nextFocus: focusCtrl.text.trim(),
          );
    }
  }
}

final _periodReviewProvider = StreamProvider.family<PeriodReviewRow?,
    ({ReviewPeriodType type, String key})>((ref, args) {
  return ref
      .watch(periodReviewRepositoryProvider)
      .watchReview(args.type, args.key);
});

class _PillarRow extends StatelessWidget {
  const _PillarRow({
    required this.category,
    required this.entries,
  });

  final Category category;
  final List<({Habit habit, HabitStats stats, StreakSummary streak})> entries;

  @override
  Widget build(BuildContext context) {
    final avgRate = entries.isEmpty
        ? 0.0
        : entries.map((e) => e.stats.completionRate).reduce((a, b) => a + b) /
            entries.length;
    final color = Color(category.colorValue);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(category.name, style: Theme.of(context).textTheme.titleSmall),
                Text('${(avgRate * 100).round()}%'),
              ],
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: avgRate,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              color: color,
              minHeight: 6,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  const _MiniStatCard({
    required this.emoji,
    required this.label,
    required this.value,
  });

  final String emoji;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.2,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
