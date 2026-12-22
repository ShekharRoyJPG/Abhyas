import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/utils/date_keys.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/schedule_engine.dart';
import '../../domain/engine/stats_engine.dart';
import '../../domain/engine/streak_engine.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/habit.dart';
import '../../shared/widgets/habit_icons.dart';
import '../../shared/widgets/heatmap.dart';
import '../habit_editor/habit_editor_screen.dart';
import '../today/widgets/check_in_dialogs.dart';
import 'widgets/habit_month_calendar.dart';

class HabitDetailScreen extends ConsumerStatefulWidget {
  const HabitDetailScreen({super.key, required this.habitId});

  final String habitId;

  @override
  ConsumerState<HabitDetailScreen> createState() => _HabitDetailScreenState();
}

class _HabitDetailScreenState extends ConsumerState<HabitDetailScreen> {
  late DateTime _calendarMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _calendarMonth = DateTime(now.year, now.month, 1);
  }

  static const _weekdayNames = [
    '',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final habits = ref.watch(activeHabitsProvider).asData?.value ?? const [];
    final habit = habits.where((h) => h.id == widget.habitId).firstOrNull;
    final logs =
        ref.watch(logsForHabitProvider(widget.habitId)).asData?.value ??
            const <HabitLog>[];

    if (habit == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Habit Detail')),
        body: const Center(child: Text('Habit not found or archived.')),
      );
    }

    final todayKey = DateKeys.todayKey(DateTime.now(), settings.dayRolloverHour);
    final streak = StreakEngine.compute(
      habit: habit,
      logs: logs,
      todayKey: todayKey,
      globalRule: settings.streakRule,
      weekStartsOn: settings.weekStartsOn,
    );
    final stats = StatsEngine.computeForHabit(
      habit: habit,
      logs: logs,
      todayKey: todayKey,
    );
    final logsByDate = {for (final l in logs) l.dateKey: l};
    final habitColor = Color(habit.colorValue);

    // Heatmap intensity values for last 365 days
    final heatmapValues = <String, double>{};
    for (final l in logs) {
      final state = ScheduleEngine.evaluateDay(
        habit: habit,
        dateKey: l.dateKey,
        todayKey: todayKey,
        log: l,
      );
      if (state == DayState.complete) {
        heatmapValues[l.dateKey] = 1.0;
      } else if (state == DayState.minimumComplete) {
        heatmapValues[l.dateKey] = 0.6;
      } else if (state == DayState.partial) {
        heatmapValues[l.dateKey] = 0.35;
      }
    }

    // Weekly completion buckets for last 8 weeks
    final weeklyBuckets = _buildWeeklyBuckets(
      habit: habit,
      logsByDate: logsByDate,
      todayKey: todayKey,
      weeks: 8,
    );

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            HabitIconBadge(iconKey: habit.iconKey, color: habitColor),
            const SizedBox(width: 8),
            Flexible(
              child: Text(habit.name, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Edit',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => openHabitEditor(context, existing: habit),
          ),
          PopupMenuButton<String>(
            onSelected: (action) =>
                _handleMenuAction(context, action, habit, todayKey),
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
              PopupMenuItem(
                value: 'pause',
                child: Text(
                  habit.pausedFrom != null ? 'Resume habit' : 'Pause 7 days',
                ),
              ),
              const PopupMenuItem(value: 'archive', child: Text('Archive')),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _KpiChip(
                label: 'Current Streak',
                value: '${streak.currentStreak}',
                icon: Icons.local_fire_department,
                color: habitColor,
              ),
              _KpiChip(
                label: 'Best Streak',
                value: '${streak.longestStreak}',
                icon: Icons.emoji_events_outlined,
                color: habitColor,
              ),
              _KpiChip(
                label: 'Rate',
                value: '${(stats.completionRate * 100).round()}%',
                icon: Icons.percent,
                color: habitColor,
              ),
              _KpiChip(
                label: 'Total Done',
                value: '${streak.totalCompletions}',
                icon: Icons.check_circle_outline,
                color: habitColor,
              ),
              _KpiChip(
                label: 'Freezes',
                value: '${streak.freezeBalance}',
                icon: Icons.ac_unit,
                color: Colors.lightBlue,
              ),
            ],
          ),
          if (stats.bestWeekday != null) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.insights_outlined),
                title: Text('Best weekday: ${_weekdayNames[stats.bestWeekday!]}'),
                subtitle: Text(
                  'Avg value: ${stats.averageValue.toStringAsFixed(1)}',
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text('Year Heatmap', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: ContributionHeatmap(
                valuesByDate: heatmapValues,
                endDateKey: todayKey,
                baseColor: habitColor,
                weekStartsOn: settings.weekStartsOn,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Calendar', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          HabitMonthCalendar(
            habit: habit,
            logsByDate: logsByDate,
            month: _calendarMonth,
            todayKey: todayKey,
            onPreviousMonth: () => setState(() {
              _calendarMonth =
                  DateTime(_calendarMonth.year, _calendarMonth.month - 1, 1);
            }),
            onNextMonth: () => setState(() {
              _calendarMonth =
                  DateTime(_calendarMonth.year, _calendarMonth.month + 1, 1);
            }),
          ),
          const SizedBox(height: 16),
          Text(
            'Weekly Completions (Last 8 Weeks)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                height: 180,
                child: RepaintBoundary(
                  child: BarChart(
                    BarChartData(
                      maxY: 7,
                      borderData: FlBorderData(show: false),
                      gridData: const FlGridData(show: false),
                      titlesData: FlTitlesData(
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (v, _) => Text('W${v.toInt() + 1}'),
                          ),
                        ),
                      ),
                      barGroups: [
                        for (var i = 0; i < weeklyBuckets.length; i++)
                          BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: weeklyBuckets[i].toDouble(),
                                color: habitColor,
                                width: 16,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('History', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (logs.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No entries logged yet.'),
              ),
            )
          else
            for (final log in logs.take(50))
              Card(
                child: ListTile(
                  title: Text(
                    [
                      log.dateKey,
                      log.status.name,
                      if (log.isBackdatedOrEdited(
                        rolloverHour: settings.dayRolloverHour,
                      ))
                        'Edited',
                    ].join(' • '),
                  ),
                  subtitle: Text(
                    [
                      'Value: ${log.value}',
                      if (log.mood != null) 'Mood: ${log.mood}/5',
                      if (log.note != null && log.note!.isNotEmpty) log.note!,
                    ].join(' · '),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_note),
                        onPressed: () async {
                          final res = await showNoteAndMoodDialog(
                            context,
                            title: '${habit.name} (${log.dateKey})',
                            initialNote: log.note,
                            initialMood: log.mood,
                          );
                          if (res != null) {
                            await ref.read(logRepositoryProvider).upsertLog(
                                  habit: habit,
                                  dateKey: log.dateKey,
                                  value: log.value,
                                  status: log.status,
                                  note: res.note,
                                  mood: res.mood,
                                );
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref
                            .read(logRepositoryProvider)
                            .softDeleteLog(log.id),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }

  List<int> _buildWeeklyBuckets({
    required Habit habit,
    required Map<String, HabitLog> logsByDate,
    required String todayKey,
    required int weeks,
  }) {
    final buckets = List<int>.filled(weeks, 0);
    for (var w = 0; w < weeks; w++) {
      final endOffset = -((weeks - 1 - w) * 7);
      var count = 0;
      for (var d = 0; d < 7; d++) {
        final dk = DateKeys.addDays(todayKey, endOffset - d);
        final state = ScheduleEngine.evaluateDay(
          habit: habit,
          dateKey: dk,
          todayKey: todayKey,
          log: logsByDate[dk],
        );
        if (state.countsAsDoneForStreak) count += 1;
      }
      buckets[w] = count;
    }
    return buckets;
  }

  Future<void> _handleMenuAction(
    BuildContext context,
    String action,
    Habit habit,
    String todayKey,
  ) async {
    final repo = ref.read(habitRepositoryProvider);
    switch (action) {
      case 'duplicate':
        await repo.upsertHabit(
          Habit(
            id: const Uuid().v4(),
            name: '${habit.name} (Copy)',
            iconKey: habit.iconKey,
            colorValue: habit.colorValue,
            categoryId: habit.categoryId,
            tags: habit.tags,
            trackingMode: habit.trackingMode,
            goalDirection: habit.goalDirection,
            targetValue: habit.targetValue,
            unit: habit.unit,
            quickIncrements: habit.quickIncrements,
            scheduleVersions: habit.scheduleVersions,
            startDate: todayKey,
            sortOrder: habit.sortOrder + 0.5,
            checklistItems: habit.checklistItems,
            choiceOptions: habit.choiceOptions,
            minimumVersion: habit.minimumVersion,
            cue: habit.cue,
          ),
        );
      case 'pause':
        if (habit.pausedFrom != null) {
          await repo.setPausedRange(habit.id);
        } else {
          await repo.setPausedRange(
            habit.id,
            pausedFrom: todayKey,
            pausedUntil: DateKeys.addDays(todayKey, 6),
          );
        }
      case 'archive':
        await repo.setArchived(habit.id, true);
        if (context.mounted) Navigator.of(context).pop();
      case 'delete':
        await repo.softDeleteHabit(habit.id);
        if (context.mounted) Navigator.of(context).pop();
    }
  }
}

class _KpiChip extends StatelessWidget {
  const _KpiChip({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: Theme.of(context).textTheme.titleMedium),
              Text(label, style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}
