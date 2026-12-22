import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/habit.dart';
import '../../shared/widgets/cosmic_ui.dart';
import '../../shared/widgets/habit_icons.dart';
import '../habit_detail/habit_detail_screen.dart';
import '../habit_editor/habit_editor_screen.dart';
import '../modules/mocks_and_errors_screen.dart';
import '../modules/planner_and_exam_screen.dart';
import '../modules/study_doubts_screen.dart';
import '../modules/study_module_screen.dart';
import '../modules/workout_module_screen.dart';
import '../templates/templates_gallery_screen.dart';
import 'pillars_manager_dialog.dart';

final _allHabitsProvider = StreamProvider<List<Habit>>((ref) {
  return ref.watch(habitRepositoryProvider).watchAllHabits();
});

enum _HabitSort { manual, nameAsc, mode }

enum _ArchiveFilter { active, all, archived }

class HabitsScreen extends ConsumerStatefulWidget {
  const HabitsScreen({super.key});

  @override
  ConsumerState<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends ConsumerState<HabitsScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  String? _categoryId;
  _ArchiveFilter _archiveFilter = _ArchiveFilter.all;
  _HabitSort _sort = _HabitSort.manual;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _duplicateHabit(Habit h, List<Habit> allHabits) async {
    final maxSort = allHabits.isEmpty
        ? 0.0
        : allHabits.map((e) => e.sortOrder).reduce((a, b) => a > b ? a : b);
    final copy = Habit(
      id: const Uuid().v4(),
      name: '${h.name} (Copy)',
      description: h.description,
      iconKey: h.iconKey,
      colorValue: h.colorValue,
      categoryId: h.categoryId,
      tags: h.tags,
      trackingMode: h.trackingMode,
      goalDirection: h.goalDirection,
      targetValue: h.targetValue,
      unit: h.unit,
      quickIncrements: h.quickIncrements,
      scheduleVersions: h.scheduleVersions,
      startDate: h.startDate,
      endDate: h.endDate,
      isArchived: false,
      reminders: const [],
      streakRuleOverride: h.streakRuleOverride,
      sortOrder: maxSort + 1.0,
      checklistItems: h.checklistItems,
      choiceOptions: h.choiceOptions,
      ratingScale: h.ratingScale,
      measurementRange: h.measurementRange,
      monthlyGoalDays: h.monthlyGoalDays,
      minimumVersion: h.minimumVersion,
      cue: h.cue,
      followOnHabitId: h.followOnHabitId,
      linkedSources: h.linkedSources,
    );
    await ref.read(habitRepositoryProvider).upsertHabit(copy);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Duplicated "${h.name}"')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allHabits = ref.watch(_allHabitsProvider).asData?.value ?? const [];
    final categories = ref.watch(categoriesProvider).asData?.value ?? const [];
    final categoriesById = {for (final c in categories) c.id: c};

    final filtered = allHabits.where((h) {
      if (_archiveFilter == _ArchiveFilter.active && h.isArchived) return false;
      if (_archiveFilter == _ArchiveFilter.archived && !h.isArchived) {
        return false;
      }
      if (_categoryId != null && h.categoryId != _categoryId) return false;
      if (_query.isNotEmpty) {
        final q = _query.toLowerCase();
        final matchesName = h.name.toLowerCase().contains(q);
        final matchesTag = h.tags.any((t) => t.toLowerCase().contains(q));
        if (!matchesName && !matchesTag) return false;
      }
      return true;
    }).toList();

    switch (_sort) {
      case _HabitSort.manual:
        filtered.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      case _HabitSort.nameAsc:
        filtered.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
      case _HabitSort.mode:
        filtered.sort(
          (a, b) => a.trackingMode.name.compareTo(b.trackingMode.name),
        );
    }

    final canReorder = _sort == _HabitSort.manual &&
        _query.isEmpty &&
        _categoryId == null &&
        _archiveFilter == _ArchiveFilter.all;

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
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Habits & Pillars',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Build better habits, one day at a time.',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton<_HabitSort>(
                      tooltip: 'Sort habits',
                      initialValue: _sort,
                      onSelected: (s) => setState(() => _sort = s),
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: _HabitSort.manual,
                          child: Text('Manual order (drag)'),
                        ),
                        PopupMenuItem(
                          value: _HabitSort.nameAsc,
                          child: Text('Name (A–Z)'),
                        ),
                        PopupMenuItem(
                          value: _HabitSort.mode,
                          child: Text('Tracking mode'),
                        ),
                      ],
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.07),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.10),
                          ),
                        ),
                        child: Icon(Icons.sort, size: 20, color: scheme.onSurface),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CosmicCircleButton(
                      icon: Icons.tune_rounded,
                      tooltip: 'Manage Pillars',
                      onTap: () => showPillarsManagerDialog(context),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 46,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  children: [
                    ActionChip(
                      avatar: const Icon(Icons.menu_book_outlined, size: 16),
                      label: const Text('Syllabus & Study'),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const StudyModuleScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ActionChip(
                      avatar: const Icon(Icons.assignment_outlined, size: 16),
                      label: const Text('Mocks & Errors'),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const MocksAndErrorsScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ActionChip(
                      avatar: const Icon(Icons.help_center_outlined, size: 16),
                      label: const Text('Study Doubts'),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const StudyDoubtsScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ActionChip(
                      avatar:
                          const Icon(Icons.fitness_center_outlined, size: 16),
                      label: const Text('Gym & 1RM'),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const WorkoutModuleScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ActionChip(
                      avatar: const Icon(Icons.schedule_outlined, size: 16),
                      label: const Text('Planner & Exam'),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const PlannerAndExamScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ActionChip(
                      avatar: const Icon(Icons.auto_awesome_outlined, size: 16),
                      label: const Text('Starter Packs'),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const TemplatesGalleryScreen(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
                child: TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    hintText: 'Search habits or tags...',
                    prefixIcon: const Icon(Icons.search),
                    isDense: true,
                    filled: true,
                    fillColor: scheme.surfaceContainerLow,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                  onChanged: (v) => setState(() => _query = v.trim()),
                ),
              ),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    for (final f in _ArchiveFilter.values) ...[
                      ChoiceChip(
                        label: Text(
                          switch (f) {
                            _ArchiveFilter.all => 'All',
                            _ArchiveFilter.active => 'Active',
                            _ArchiveFilter.archived => 'Archived',
                          },
                        ),
                        selected: _archiveFilter == f,
                        onSelected: (_) => setState(() => _archiveFilter = f),
                      ),
                      const SizedBox(width: 6),
                    ],
                    for (final c in categories) ...[
                      FilterChip(
                        label: Text(c.name),
                        selected: _categoryId == c.id,
                        onSelected: (sel) =>
                            setState(() => _categoryId = sel ? c.id : null),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: CosmicPillButton(
                          label: 'Add Habit',
                          icon: Icons.add,
                          onTap: () => openHabitEditor(context),
                        ),
                      )
                    : canReorder
                        ? ReorderableListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                            itemCount: filtered.length,
                            onReorderItem: (oldIndex, newIndex) async {
                              final moved = filtered[oldIndex];
                              final double nextOrder;
                              if (newIndex == 0) {
                                nextOrder = filtered.first.sortOrder - 1.0;
                              } else if (newIndex >= filtered.length - 1) {
                                nextOrder = filtered.last.sortOrder + 1.0;
                              } else {
                                final before = filtered[newIndex - 1].sortOrder;
                                final after = filtered[newIndex].sortOrder;
                                nextOrder = (before + after) / 2.0;
                              }
                              await ref
                                  .read(habitRepositoryProvider)
                                  .updateSortOrder(moved.id, nextOrder);
                            },
                            itemBuilder: (ctx, i) => _buildHabitTile(
                              context,
                              filtered[i],
                              allHabits,
                              categoriesById[filtered[i].categoryId]?.name,
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                            itemCount: filtered.length,
                            itemBuilder: (ctx, i) => _buildHabitTile(
                              context,
                              filtered[i],
                              allHabits,
                              categoriesById[filtered[i].categoryId]?.name,
                            ),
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
                            const Text('🏆', style: TextStyle(fontSize: 20)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Stay Consistent!',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    "You're doing great!",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                            color: scheme.onSurfaceVariant),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    CosmicPillButton(
                      label: 'Add Habit',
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

  Widget _buildHabitTile(
    BuildContext context,
    Habit h,
    List<Habit> allHabits,
    String? categoryName,
  ) {
    final color = Color(h.colorValue);
    final scheme = Theme.of(context).colorScheme;
    final subtitleParts = [
      h.trackingMode.name,
      ?categoryName,
      if (h.tags.isNotEmpty) h.tags.map((t) => '#$t').join(' '),
      if (h.isArchived) 'Archived',
    ];
    final targetLabel = h.targetValue > 1
        ? '${h.targetValue.toInt()}${h.unit != null ? ' ${h.unit}' : ''}'
        : '';
    return Padding(
      key: ValueKey(h.id),
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        borderRadius: 18,
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 10),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => HabitDetailScreen(habitId: h.id),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                HabitIconBadge(iconKey: h.iconKey, color: color),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        h.name,
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitleParts.join(' • '),
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: scheme.onSurfaceVariant),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (targetLabel.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Text(
                      targetLabel,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ),
                IconButton(
                  tooltip: 'Edit',
                  icon: const Icon(Icons.edit_outlined, size: 19),
                  onPressed: () => openHabitEditor(context, existing: h),
                ),
                IconButton(
                  tooltip: 'Delete',
                  icon: Icon(
                    Icons.delete_outline,
                    size: 19,
                    color: scheme.error,
                  ),
                  onPressed: () => _confirmDeleteHabit(h),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, size: 19),
                  onSelected: (action) {
                    switch (action) {
                      case 'duplicate':
                        _duplicateHabit(h, allHabits);
                      case 'archive':
                        ref
                            .read(habitRepositoryProvider)
                            .setArchived(h.id, !h.isArchived);
                      case 'delete':
                        _confirmDeleteHabit(h);
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'duplicate',
                      child: Text('Duplicate'),
                    ),
                    PopupMenuItem(
                      value: 'archive',
                      child: Text(h.isArchived ? 'Restore' : 'Archive'),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text(
                        'Delete',
                        style: TextStyle(color: scheme.error),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: h.isArchived ? 0.0 : 0.35,
                minHeight: 4,
                backgroundColor: Colors.white.withValues(alpha: 0.07),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDeleteHabit(Habit h) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Habit?'),
        content: Text('Delete "${h.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(habitRepositoryProvider).softDeleteHabit(h.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Deleted "${h.name}"')),
        );
      }
    }
  }
}
