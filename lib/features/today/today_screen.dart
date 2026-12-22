import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_keys.dart';
import '../../core/utils/exam_date_helper.dart';
import '../../core/utils/greeting_helper.dart';
import '../../data/repositories/log_repository.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/engine/reminder_health_evaluator.dart';
import '../../domain/engine/schedule_engine.dart';
import '../../domain/engine/streak_engine.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/habit.dart';
import '../../platform/reminder_platform_bridge.dart';
import '../../shared/widgets/cosmic_ui.dart';
import '../habit_detail/habit_detail_screen.dart';
import '../habit_editor/habit_editor_screen.dart';
import '../modules/exam_goal_dialog.dart';
import '../modules/study_doubts_screen.dart';
import '../onboarding/user_profile_provider.dart';
import '../sync_setup/sync_controller.dart';
import '../sync_setup/sync_setup_screen.dart';
import 'today_controller.dart';
import 'widgets/check_in_dialogs.dart';
import 'widgets/habit_card.dart';

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  bool _showSearch = false;

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(appSettingsProvider).asData?.value ?? const AppSettings();
    final filter = ref.watch(todayFilterProvider);
    final habitsAsync = ref.watch(activeHabitsProvider);
    final categories = ref.watch(categoriesProvider).asData?.value ?? const [];
    final logsAsync = ref.watch(logsForDateProvider(filter.selectedDateKey));

    final todayKey = DateKeys.todayKey(DateTime.now(), settings.dayRolloverHour);
    final viewMode = filter.viewModeOverride ?? settings.defaultViewMode;
    final habits = habitsAsync.asData?.value ?? const <Habit>[];
    final logs = logsAsync.asData?.value ?? const <String, HabitLog>{};
    final examGoal = ref.watch(primaryExamGoalProvider).asData?.value;
    final daysToExam = examGoal == null
        ? null
        : ExamDateHelper.daysLeft(examGoal.examDate, todayKey);

    // Filter to scheduled & matching search/category
    final visible = habits.where((h) {
      if (!ScheduleEngine.isScheduledOn(h, filter.selectedDateKey)) {
        return false;
      }
      if (filter.selectedCategoryId != null &&
          h.categoryId != filter.selectedCategoryId) {
        return false;
      }
      if (filter.searchQuery.isNotEmpty) {
        final q = filter.searchQuery.toLowerCase();
        if (!h.name.toLowerCase().contains(q) &&
            !h.tags.any((t) => t.toLowerCase().contains(q))) {
          return false;
        }
      }
      return true;
    }).toList();

    var doneCount = 0;
    for (final h in visible) {
      final state = ScheduleEngine.evaluateDay(
        habit: h,
        dateKey: filter.selectedDateKey,
        todayKey: todayKey,
        log: logs[h.id],
      );
      if (state.countsAsDoneForStreak) doneCount += 1;
    }

    final progress = visible.isNotEmpty ? doneCount / visible.length : 0.0;
    final allLogs = ref.watch(allLogsProvider).asData?.value ?? const [];
    final logsByHabit = <String, List<HabitLog>>{};
    for (final l in allLogs) {
      logsByHabit.putIfAbsent(l.habitId, () => []).add(l);
    }

    var bestDayStreak = 0;
    for (final h in habits) {
      final s = StreakEngine.compute(
        habit: h,
        logs: logsByHabit[h.id] ?? const [],
        todayKey: todayKey,
        globalRule: settings.streakRule,
        weekStartsOn: settings.weekStartsOn,
      );
      if (s.currentStreak > bestDayStreak) {
        bestDayStreak = s.currentStreak;
      }
    }

    final atRiskHabits = <Habit>[];
    if (filter.selectedDateKey == todayKey) {
      for (final h in visible) {
        final state = ScheduleEngine.evaluateDay(
          habit: h,
          dateKey: todayKey,
          todayKey: todayKey,
          log: logs[h.id],
        );
        if (!state.countsAsDoneForStreak && !state.isNeutral) {
          final s = StreakEngine.compute(
            habit: h,
            logs: logsByHabit[h.id] ?? const [],
            todayKey: todayKey,
            globalRule: settings.streakRule,
            weekStartsOn: settings.weekStartsOn,
          );
          if (s.currentStreak >= 1) atRiskHabits.add(h);
        }
      }
    }

    final selectedDt = DateKeys.parse(filter.selectedDateKey);
    final subtitleDate = DateFormat('EEEE, d MMM').format(selectedDt);
    final profile = ref.watch(userProfileProvider);
    final greeting = GreetingHelper.build(
      DateTime.now(),
      userName: profile.userName,
    );
    final scheme = Theme.of(context).colorScheme;
    final pct = (progress * 100).round();

    return Scaffold(
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () => _showEditNameDialog(
                                        context,
                                        ref,
                                        profile.userName,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            greeting.headline,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                  color: scheme.onSurface
                                                      .withValues(alpha: 0.85),
                                                ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            profile.userName.trim().isEmpty
                                                ? 'Tap to add name ✨'
                                                : '${profile.userName.trim()} ✨',
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            greeting.subtitle,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color:
                                                      scheme.onSurfaceVariant,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _SyncStatusIcon(),
                                      const SizedBox(width: 4),
                                      CosmicCircleButton(
                                        icon: Icons.search,
                                        tooltip: 'Search habits',
                                        size: 34,
                                        onTap: () => setState(
                                          () => _showSearch = !_showSearch,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      CosmicCircleButton(
                                        icon: Icons.bar_chart_rounded,
                                        tooltip: 'View Stats',
                                        size: 34,
                                        onTap: () => context.go('/stats'),
                                      ),
                                      const SizedBox(width: 6),
                                      CosmicCircleButton(
                                        icon: Icons.settings_outlined,
                                        tooltip: 'Settings',
                                        size: 34,
                                        onTap: () => context.go('/settings'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              GlassCard(
                                glow: true,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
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
                                              value: progress,
                                              strokeWidth: 7,
                                              strokeCap: StrokeCap.round,
                                              valueColor:
                                                  const AlwaysStoppedAnimation<
                                                      Color>(kCosmicGlow),
                                              backgroundColor: kCosmicViolet
                                                  .withValues(alpha: 0.22),
                                            ),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                '$pct%',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                              ),
                                              Text(
                                                'Today',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall
                                                    ?.copyWith(
                                                      color: scheme
                                                          .onSurfaceVariant,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: 1,
                                      height: 46,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                      ),
                                      color: Colors.white.withValues(alpha: 0.12),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '$doneCount / ${visible.length}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                ),
                                          ),
                                          Text(
                                            'Today ($doneCount/${visible.length})',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color:
                                                      scheme.onSurfaceVariant,
                                                ),
                                          ),
                                          Text(
                                            subtitleDate,
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall
                                                ?.copyWith(
                                                  color: const Color(0xFFC4B5FD),
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: kCosmicViolet
                                            .withValues(alpha: 0.24),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: kCosmicGlow
                                              .withValues(alpha: 0.36),
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Text(
                                                '🔥',
                                                style: TextStyle(fontSize: 16),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                '$bestDayStreak',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            'Day Streak',
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall
                                                ?.copyWith(
                                                  color:
                                                      scheme.onSurfaceVariant,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: _QuickActionTile(
                                icon: Icons.add_rounded,
                                label: 'Add Habit',
                                highlight: true,
                                onTap: () => openHabitEditor(context),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _QuickActionTile(
                                icon: Icons.bar_chart_rounded,
                                label: 'View Stats',
                                onTap: () => context.go('/stats'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _QuickActionTile(
                                icon: Icons.calendar_month_rounded,
                                label: 'Calendar',
                                onTap: () => ref
                                    .read(todayFilterProvider.notifier)
                                    .selectDate(todayKey),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _QuickActionTile(
                                icon: Icons.track_changes_rounded,
                                label: 'Goals',
                                onTap: () => showExamGoalEditorDialog(
                                  context,
                                  ref,
                                  examGoal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: _DateStrip(
                        todayKey: todayKey,
                        selectedDateKey: filter.selectedDateKey,
                        backfillWindowDays: settings.backfillWindowDays,
                        onSelectDate: (dk) => ref
                            .read(todayFilterProvider.notifier)
                            .selectDate(dk),
                      ),
                    ),
                    if (examGoal != null)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
                          child: GlassCard(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 9,
                            ),
                            borderRadius: 14,
                            color: (daysToExam != null && daysToExam <= 30)
                                ? scheme.tertiaryContainer
                                : null,
                            onTap: () => showExamGoalEditorDialog(
                              context,
                              ref,
                              examGoal,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.event_available_outlined,
                                  size: 18,
                                  color: scheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    ExamDateHelper.countdownText(
                                      examGoal.examName,
                                      examGoal.examDate,
                                      todayKey,
                                    ),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Icon(
                                  Icons.edit_calendar_outlined,
                                  size: 16,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    if (habits.any((h) => h.reminders.any((r) => r.enabled)))
                      SliverToBoxAdapter(
                        child: _ReminderNudgeBanner(
                          hasAlarmReminders: habits.any(
                            (h) => h.reminders.any(
                              (r) => r.enabled && r.style == ReminderStyle.alarm,
                            ),
                          ),
                        ),
                      ),
                    if (_showSearch || filter.searchQuery.isNotEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search habits or tags...',
                              prefixIcon: const Icon(Icons.search),
                              isDense: true,
                              filled: true,
                              fillColor: scheme.surfaceContainerLow,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onChanged: (q) => ref
                                .read(todayFilterProvider.notifier)
                                .setSearch(q),
                          ),
                        ),
                      ),
                    if (categories.isNotEmpty)
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 44,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: FilterChip(
                                  label: const Text('All'),
                                  selected: filter.selectedCategoryId == null,
                                  onSelected: (_) => ref
                                      .read(todayFilterProvider.notifier)
                                      .selectCategory(null),
                                ),
                              ),
                              for (final cat in categories)
                                Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: FilterChip(
                                    label: Text(cat.name),
                                    selected:
                                        filter.selectedCategoryId == cat.id,
                                    onSelected: (_) => ref
                                        .read(todayFilterProvider.notifier)
                                        .selectCategory(cat.id),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    if (atRiskHabits.isNotEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          child: Card(
                            color: scheme.errorContainer,
                            child: ListTile(
                              dense: true,
                              leading: Icon(
                                Icons.local_fire_department,
                                color: scheme.onErrorContainer,
                              ),
                              title: Text(
                                'Streaks at risk today: ${atRiskHabits.map((h) => h.name).join(', ')}',
                                style: TextStyle(color: scheme.onErrorContainer),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
                        child: Row(
                          children: [
                            Icon(
                              Icons.auto_awesome,
                              size: 18,
                              color: kCosmicGlow,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Today's Habits",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              tooltip: viewMode == ViewMode.list
                                  ? 'Grid view'
                                  : 'List view',
                              icon: Icon(
                                viewMode == ViewMode.list
                                    ? Icons.grid_view_outlined
                                    : Icons.view_list_outlined,
                                size: 20,
                              ),
                              onPressed: () => ref
                                  .read(todayFilterProvider.notifier)
                                  .toggleViewMode(viewMode),
                            ),
                            TextButton(
                              onPressed: () => context.go('/habits'),
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFFC4B5FD),
                              ),
                              child: const Text('See All →'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (visible.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _EmptyTodayState(
                          onAddHabit: () => openHabitEditor(context),
                        ),
                      )
                    else if (viewMode == ViewMode.list)
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        sliver: SliverList.builder(
                          itemCount: visible.length,
                          itemBuilder: (ctx, i) => _buildCard(
                            ctx,
                            ref,
                            visible[i],
                            logs[visible[i].id],
                            filter.selectedDateKey,
                            todayKey,
                            settings.dayRolloverHour,
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        sliver: SliverGrid.builder(
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 420,
                            mainAxisExtent: 140,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 8,
                          ),
                          itemCount: visible.length,
                          itemBuilder: (ctx, i) => _buildCard(
                            ctx,
                            ref,
                            visible[i],
                            logs[visible[i].id],
                            filter.selectedDateKey,
                            todayKey,
                            settings.dayRolloverHour,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: GlassCard(
                        borderRadius: 20,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            const Text(
                              '🌱',
                              style: TextStyle(fontSize: 22),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Discipline today,\nFreedom tomorrow...',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontStyle: FontStyle.italic,
                                      color: scheme.onSurface
                                          .withValues(alpha: 0.9),
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    CosmicPillButton(
                      label: 'New Habit',
                      icon: Icons.add,
                      onTap: () => openHabitEditor(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    WidgetRef ref,
    Habit habit,
    HabitLog? log,
    String dateKey,
    String todayKey,
    int rolloverHour,
  ) {
    final dayState = ScheduleEngine.evaluateDay(
      habit: habit,
      dateKey: dateKey,
      todayKey: todayKey,
      log: log,
    );
    final logRepo = ref.read(logRepositoryProvider);

    Future<void> runWithUndo(
      Future<LogUndoToken> Function() action,
      String label,
    ) async {
      final token = await action();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 5),
            content: Text(label),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () => logRepo.restoreUndo(token),
            ),
          ),
        );
    }

    return HabitCard(
      habit: habit,
      log: log,
      dayState: dayState,
      dateKey: dateKey,
      rolloverHour: rolloverHour,
      onToggleCheckbox: () {
        final nextVal = (log?.value ?? 0) >= 1.0 ? 0.0 : 1.0;
        runWithUndo(
          () => logRepo.upsertLog(
            habit: habit,
            dateKey: dateKey,
            value: nextVal,
          ),
          nextVal >= 1.0 ? 'Completed ${habit.name}' : 'Unchecked ${habit.name}',
        );
      },
      onSetValue: (val) => runWithUndo(
        () => logRepo.upsertLog(
          habit: habit,
          dateKey: dateKey,
          value: val,
        ),
        'Updated ${habit.name}',
      ),
      onToggleChecklistItem: (itemId, checked) {
        final next = Map<String, bool>.from(log?.checklistState ?? const {});
        next[itemId] = checked;
        final doneCount = next.values.where((v) => v).length.toDouble();
        runWithUndo(
          () => logRepo.upsertLog(
            habit: habit,
            dateKey: dateKey,
            value: doneCount,
            checklistState: next,
          ),
          'Updated ${habit.name}',
        );
      },
      onSelectChoice: (key) => runWithUndo(
        () => logRepo.upsertLog(
          habit: habit,
          dateKey: dateKey,
          value: 1,
          choiceKey: key,
        ),
        'Logged ${habit.name}: $key',
      ),
      onSetText: (txt) => runWithUndo(
        () => logRepo.upsertLog(
          habit: habit,
          dateKey: dateKey,
          value: 1,
          textValue: txt,
        ),
        'Saved note for ${habit.name}',
      ),
      onSetRating: (rating) => runWithUndo(
        () => logRepo.upsertLog(
          habit: habit,
          dateKey: dateKey,
          value: rating.toDouble(),
          rating: rating,
        ),
        'Rated ${habit.name}: $rating',
      ),
      onSkip: () => runWithUndo(
        () => logRepo.upsertLog(
          habit: habit,
          dateKey: dateKey,
          value: 0,
          status: LogStatus.skipped,
        ),
        'Skipped ${habit.name}',
      ),
      onFreeze: () => runWithUndo(
        () => logRepo.upsertLog(
          habit: habit,
          dateKey: dateKey,
          value: 0,
          status: LogStatus.frozen,
        ),
        'Froze ${habit.name}',
      ),
      onNoteAndMood: () async {
        final res = await showNoteAndMoodDialog(
          context,
          title: habit.name,
          initialNote: log?.note,
          initialMood: log?.mood,
        );
        if (res != null) {
          await logRepo.upsertLog(
            habit: habit,
            dateKey: dateKey,
            value: log?.value ?? 0,
            status: log?.status ?? LogStatus.normal,
            note: res.note,
            mood: res.mood,
          );
        }
      },
      onEdit: () => openHabitEditor(context, existing: habit),
      onArchive: () => ref.read(habitRepositoryProvider).setArchived(habit.id, true),
      onAddDoubt: habit.allowsDoubts
          ? () => StudyDoubtsScreen.showAddDoubtDialog(
                context,
                ref,
                initialTitle: '${habit.name}: ',
              )
          : null,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => HabitDetailScreen(habitId: habit.id),
        ),
      ),
    );
  }

  Future<void> _showEditNameDialog(
    BuildContext context,
    WidgetRef ref,
    String currentName,
  ) async {
    final ctrl = TextEditingController(text: currentName);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Your Name'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Name for Today greeting',
            hintText: 'e.g. Shekhar',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              await ref
                  .read(userProfileProvider.notifier)
                  .setUserName(ctrl.text);
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    ctrl.dispose();
  }
}

class _ReminderNudgeBanner extends ConsumerStatefulWidget {
  const _ReminderNudgeBanner({required this.hasAlarmReminders});

  final bool hasAlarmReminders;

  @override
  ConsumerState<_ReminderNudgeBanner> createState() =>
      _ReminderNudgeBannerState();
}

class _ReminderNudgeBannerState extends ConsumerState<_ReminderNudgeBanner> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final bridge = ref.read(reminderPlatformBridgeProvider);
    final dismissedUntil = await bridge.getNudgeDismissedUntilMs();
    if (dismissedUntil != null &&
        DateTime.now().millisecondsSinceEpoch < dismissedUntil) {
      return;
    }
    final snap = await bridge.inspect();
    final report = ReminderHealthEvaluator.evaluate(
      ReminderHealthInput(
        isWindows: snap.isWindows,
        notificationsEnabled: snap.notificationsEnabled,
        remindersChannelOk: snap.remindersChannelOk,
        alarmsChannelOk: snap.alarmsChannelOk,
        exactAlarmsAllowed: snap.exactAlarmsAllowed,
        batteryOptDisabledConfirmed: snap.batteryOptDisabledConfirmed,
        oemAutoStartConfirmed: snap.oemAutoStartConfirmed,
        manufacturer: snap.manufacturer,
        hasAlarmReminders: widget.hasAlarmReminders,
      ),
    );
    if (mounted && report.hasAnyIssue) {
      setState(() => _visible = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Card(
        child: ListTile(
          dense: true,
          leading: Icon(
            Icons.shield_outlined,
            color: Theme.of(context).colorScheme.primary,
          ),
          title: const Text('Reminders may need a quick check'),
          subtitle: const Text(
            'Verify permissions & battery settings so reminders ring.',
          ),
          trailing: Wrap(
            spacing: 4,
            children: [
              TextButton(
                onPressed: () async {
                  await ref
                      .read(reminderPlatformBridgeProvider)
                      .dismissNudgeFor7Days();
                  if (mounted) setState(() => _visible = false);
                },
                child: const Text('Dismiss'),
              ),
              FilledButton.tonal(
                onPressed: () =>
                    context.push('/settings/reminders/reliability'),
                child: const Text('Fix'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SyncStatusIcon extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(syncControllerProvider).indicator;
    final icon = switch (status) {
      SyncIndicatorStatus.localOnly => Icons.cloud_off_outlined,
      SyncIndicatorStatus.synced => Icons.cloud_done_outlined,
      SyncIndicatorStatus.syncing => Icons.cloud_sync_outlined,
      SyncIndicatorStatus.offline => Icons.cloud_off,
      SyncIndicatorStatus.error => Icons.sync_problem_outlined,
    };
    return IconButton(
      tooltip: 'Sync: ${status.name}',
      icon: Icon(icon),
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const SyncSetupScreen()),
      ),
    );
  }
}

class _DateStrip extends StatelessWidget {
  const _DateStrip({
    required this.todayKey,
    required this.selectedDateKey,
    required this.backfillWindowDays,
    required this.onSelectDate,
  });

  final String todayKey;
  final String selectedDateKey;
  final int backfillWindowDays;
  final ValueChanged<String> onSelectDate;

  @override
  Widget build(BuildContext context) {
    final days = [
      for (var offset = 0; offset >= -13; offset--)
        DateKeys.addDays(todayKey, offset),
    ];

    return SizedBox(
      height: 68,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        reverse: true,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: days.length,
        itemBuilder: (ctx, i) {
          final dk = days[i];
          final dt = DateKeys.parse(dk);
          final isSelected = dk == selectedDateKey;
          final daysAgo = DateKeys.parse(todayKey).difference(dt).inDays;
          final blocked =
              backfillWindowDays > 0 && daysAgo > backfillWindowDays;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: blocked
                  ? () {
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Backfill is limited to $backfillWindowDays days.',
                          ),
                        ),
                      );
                    }
                  : () => onSelectDate(dk),
              child: Container(
                width: 48,
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [kCosmicGlow, kCosmicViolet, kCosmicDeep],
                        )
                      : null,
                  color: isSelected
                      ? null
                      : const Color(0xFF140E2A).withValues(alpha: 0.68),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected
                        ? kCosmicGlow.withValues(alpha: 0.7)
                        : Colors.white.withValues(alpha: 0.12),
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: kCosmicViolet.withValues(alpha: 0.42),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      DateFormat.E().format(dt),
                      style: Theme.of(ctx).textTheme.labelSmall?.copyWith(
                            color: isSelected
                                ? Colors.white
                                : Theme.of(ctx).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    Text(
                      '${dt.day}',
                      style: Theme.of(ctx).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? Colors.white
                                : Theme.of(ctx).colorScheme.onSurface,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EmptyTodayState extends StatelessWidget {
  const _EmptyTodayState({required this.onAddHabit});

  final VoidCallback onAddHabit;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: 56,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'No habits scheduled for this day',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: onAddHabit,
              icon: const Icon(Icons.add),
              label: const Text('Create your first habit'),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.highlight = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 6),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (highlight)
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [kCosmicGlow, kCosmicViolet],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: kCosmicViolet.withValues(alpha: 0.45),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Icon(icon, size: 18, color: Colors.white),
            )
          else
            SizedBox(
              height: 28,
              child: Icon(
                icon,
                size: 24,
                color: kCosmicGlow,
              ),
            ),
          const SizedBox(height: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
