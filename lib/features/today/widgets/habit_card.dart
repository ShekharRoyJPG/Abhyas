import 'package:material_ui/material_ui.dart';

import '../../../domain/engine/schedule_engine.dart';
import '../../../domain/models/enums.dart';
import '../../../domain/models/habit.dart';
import '../../../shared/theme/theme_extensions.dart';
import '../../../shared/widgets/habit_icons.dart';
import 'check_in_dialogs.dart';
import 'timer_controls.dart';

/// Renders a habit card on Today with controls for all 13 tracking modes.
class HabitCard extends StatelessWidget {
  const HabitCard({
    super.key,
    required this.habit,
    required this.log,
    required this.dayState,
    required this.dateKey,
    required this.rolloverHour,
    required this.onToggleCheckbox,
    required this.onSetValue,
    required this.onToggleChecklistItem,
    required this.onSelectChoice,
    required this.onSetText,
    required this.onSetRating,
    required this.onSkip,
    required this.onFreeze,
    required this.onNoteAndMood,
    required this.onEdit,
    required this.onArchive,
    this.onAddDoubt,
    this.onTap,
  });

  final Habit habit;
  final HabitLog? log;
  final DayState dayState;
  final String dateKey;
  final int rolloverHour;

  final VoidCallback onToggleCheckbox;
  final ValueChanged<double> onSetValue;
  final void Function(String itemId, bool checked) onToggleChecklistItem;
  final ValueChanged<String> onSelectChoice;
  final ValueChanged<String> onSetText;
  final ValueChanged<int> onSetRating;
  final VoidCallback onSkip;
  final VoidCallback onFreeze;
  final VoidCallback onNoteAndMood;
  final VoidCallback onEdit;
  final VoidCallback onArchive;
  final VoidCallback? onAddDoubt;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ext = theme.extension<HabitThemeExtension>() ??
        HabitThemeExtension.defaults;
    final habitColor = Color(habit.colorValue);
    final isCompact = ext.cardStyle == CardStyle.compact;
    final isDone = dayState.countsAsDoneForStreak;

    return Dismissible(
      key: ValueKey('dismiss_${habit.id}_$dateKey'),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          onToggleCheckbox();
        } else {
          onSkip();
        }
        return false; // Keep card visible; state updates reactively.
      },
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: habitColor.withValues(alpha: 0.2),
        child: Icon(Icons.check, color: habitColor),
      ),
      secondaryBackground: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: theme.colorScheme.surfaceContainerHighest,
        child: const Icon(Icons.skip_next),
      ),
      child: GestureDetector(
        onTap: onTap,
        onSecondaryTapDown: (details) =>
            _showContextMenu(context, details.globalPosition),
        child: Container(
          margin: EdgeInsets.symmetric(vertical: isCompact ? 3 : 5),
          decoration: BoxDecoration(
            color: theme.brightness == Brightness.dark
                ? const Color(0xFF171130).withValues(alpha: 0.76)
                : theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(ext.cornerRadius),
            border: Border.all(
              color: theme.brightness == Brightness.dark
                  ? Colors.white.withValues(alpha: 0.10)
                  : theme.colorScheme.outlineVariant,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(isCompact ? 10 : 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: habitColor.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: habitColor.withValues(alpha: 0.30),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: HabitIconBadge(
                        iconKey: habit.iconKey,
                        color: habitColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  habit.name,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    decoration: isDone &&
                                            habit.trackingMode ==
                                                TrackingMode.checkbox
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (dayState == DayState.minimumComplete) ...[
                                const SizedBox(width: 6),
                                Chip(
                                  label: const Text('Min'),
                                  visualDensity: VisualDensity.compact,
                                  padding: EdgeInsets.zero,
                                ),
                              ],
                              if (dayState == DayState.skipped ||
                                  dayState == DayState.frozen) ...[
                                const SizedBox(width: 6),
                                Icon(
                                  dayState == DayState.frozen
                                      ? Icons.ac_unit
                                      : Icons.skip_next,
                                  size: 16,
                                  color: theme.colorScheme.secondary,
                                ),
                              ],
                            ],
                          ),
                          if (habit.cue != null && habit.cue!.isNotEmpty)
                            Text(
                              habit.cue!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            )
                          else if (habit.trackingMode == TrackingMode.count &&
                              habit.targetValue > 0) ...[
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(3),
                              child: LinearProgressIndicator(
                                value: ((log?.value ?? 0.0) / habit.targetValue)
                                    .clamp(0.0, 1.0),
                                minHeight: 6,
                                backgroundColor: theme.colorScheme.outlineVariant,
                                color: habitColor,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildPrimaryControl(context, habitColor),
                  ],
                ),
                if (habit.allowsDoubts && onAddDoubt != null) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ActionChip(
                      avatar: const Icon(Icons.help_center_outlined, size: 16),
                      label: const Text('Add Doubt'),
                      visualDensity: VisualDensity.compact,
                      onPressed: onAddDoubt,
                    ),
                  ),
                ],
                if (habit.trackingMode == TrackingMode.checklist &&
                    habit.checklistItems.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _buildChecklist(context),
                ],
                if (habit.trackingMode == TrackingMode.choice &&
                    habit.choiceOptions.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _buildChoiceChips(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPrimaryControl(BuildContext context, Color habitColor) {
    final currentValue = log?.value ?? 0.0;
    final isDone = dayState.countsAsDoneForStreak;

    switch (habit.trackingMode) {
      case TrackingMode.checkbox:
        return Semantics(
          button: true,
          toggled: isDone,
          label:
              '${habit.name}, ${isDone ? "completed" : "not completed"}, tap to toggle',
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onToggleCheckbox,
            child: Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDone
                      ? Theme.of(context).colorScheme.primary
                      : Colors.transparent,
                  border: Border.all(
                    color: isDone
                        ? Theme.of(context).colorScheme.primary
                        : const Color(0xFF3A4152),
                    width: 2,
                  ),
                ),
                child: Icon(
                  isDone ? Icons.check : Icons.circle_outlined,
                  size: isDone ? 20 : 18,
                  color: isDone
                      ? Theme.of(context).colorScheme.onPrimary
                      : Colors.transparent,
                ),
              ),
            ),
          ),
        );

      case TrackingMode.count:
        final step =
            habit.quickIncrements.isNotEmpty ? habit.quickIncrements.first : 1.0;
        return GestureDetector(
          onLongPress: () async {
            final entered = await showNumericEntryDialog(
              context,
              habit: habit,
              initialValue: currentValue,
            );
            if (entered != null) onSetValue(entered);
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                iconSize: 20,
                onPressed: currentValue > 0
                    ? () => onSetValue((currentValue - step).clamp(0, 999999))
                    : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text(
                '${_fmt(currentValue)}/${_fmt(habit.targetValue)}',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              IconButton(
                iconSize: 20,
                onPressed: () => onSetValue(currentValue + step),
                icon: Icon(Icons.add_circle, color: habitColor),
              ),
            ],
          ),
        );

      case TrackingMode.limit:
        final stayedUnder = log != null && currentValue <= habit.targetValue;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.tonal(
              onPressed: () => onSetValue(0),
              child: Text(stayedUnder ? 'Under (${_fmt(currentValue)})' : 'Stayed under'),
            ),
            IconButton(
              iconSize: 20,
              tooltip: 'Add usage',
              onPressed: () => onSetValue(currentValue + 5),
              icon: const Icon(Icons.add),
            ),
          ],
        );

      case TrackingMode.timer:
      case TrackingMode.pomodoro:
        return HabitTimerControl(
          habit: habit,
          dateKey: dateKey,
          loggedValue: currentValue,
          onLogSeconds: (sec) => onSetValue(sec.toDouble()),
          onLogPomodoroCycle: () => onSetValue(currentValue + 1),
        );

      case TrackingMode.timeRange:
        return FilledButton.tonal(
          onPressed: () async {
            final res = await showTimeRangeDialog(
              context,
              habit: habit,
              anchorDateKey: dateKey,
              rolloverHour: rolloverHour,
            );
            if (res != null) {
              onSetValue(currentValue + res.netHours);
            }
          },
          child: Text(
            currentValue > 0
                ? '${currentValue.toStringAsFixed(1)}h / ${_fmt(habit.targetValue)}h'
                : 'Log block',
          ),
        );

      case TrackingMode.measurement:
        final unit = habit.unit ?? '';
        return OutlinedButton(
          onPressed: () async {
            final val = await showNumericEntryDialog(
              context,
              habit: habit,
              initialValue: currentValue > 0 ? currentValue : null,
            );
            if (val != null) onSetValue(val);
          },
          child: Text(
            log != null ? '${_fmt(currentValue)} $unit'.trim() : 'Enter $unit'.trim(),
          ),
        );

      case TrackingMode.rating:
        final currentRating = log?.rating ?? 0;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var r = 1; r <= habit.ratingScale.clamp(1, 5); r++)
              InkWell(
                onTap: () => onSetRating(r),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Icon(
                    r <= currentRating ? Icons.star : Icons.star_border,
                    size: 20,
                    color: r <= currentRating ? Colors.amber : null,
                  ),
                ),
              ),
          ],
        );

      case TrackingMode.checklist:
        final checkedCount = habit.checklistItems
            .where((i) => log?.checklistState[i.id] == true)
            .length;
        return Text(
          '$checkedCount/${habit.checklistItems.length}',
          style: Theme.of(context).textTheme.labelLarge,
        );

      case TrackingMode.choice:
        return Text(
          log?.choiceKey ?? 'Pick',
          style: Theme.of(context).textTheme.labelMedium,
        );

      case TrackingMode.text:
        final hasText = log?.textValue?.isNotEmpty == true;
        return OutlinedButton(
          onPressed: () async {
            final txt = await showTextCheckInDialog(
              context,
              habit: habit,
              initialText: log?.textValue,
            );
            if (txt != null && txt.isNotEmpty) onSetText(txt);
          },
          child: Text(hasText ? 'Edit note' : 'Write'),
        );

      case TrackingMode.quit:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.tonal(
              onPressed: onToggleCheckbox,
              child: Text(isDone ? 'Clean' : 'Mark clean'),
            ),
            TextButton(
              onPressed: () => onSetValue(0),
              child: const Text('Slipped'),
            ),
          ],
        );

      case TrackingMode.linked:
        return Chip(
          label: Text('${_fmt(currentValue)} / ${_fmt(habit.targetValue)}'),
        );
    }
  }

  Widget _buildChecklist(BuildContext context) {
    final state = log?.checklistState ?? const {};
    return Column(
      children: [
        for (final item in habit.checklistItems)
          CheckboxListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(item.label),
            value: state[item.id] ?? false,
            onChanged: (v) => onToggleChecklistItem(item.id, v ?? false),
          ),
      ],
    );
  }

  Widget _buildChoiceChips() {
    final selected = log?.choiceKey;
    return Wrap(
      spacing: 8,
      children: [
        for (final opt in habit.choiceOptions)
          ChoiceChip(
            label: Text(opt.label),
            selected: selected == opt.key,
            onSelected: (_) => onSelectChoice(opt.key),
          ),
      ],
    );
  }

  Future<void> _showContextMenu(BuildContext context, Offset position) async {
    final selected = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy,
        position.dx + 1,
        position.dy + 1,
      ),
      items: const [
        PopupMenuItem(value: 'complete', child: Text('Complete')),
        PopupMenuItem(value: 'skip', child: Text('Skip day')),
        PopupMenuItem(value: 'freeze', child: Text('Use freeze')),
        PopupMenuItem(value: 'note', child: Text('Add note & mood')),
        PopupMenuItem(value: 'edit', child: Text('Edit habit')),
        PopupMenuItem(value: 'archive', child: Text('Archive')),
      ],
    );
    switch (selected) {
      case 'complete':
        onToggleCheckbox();
      case 'skip':
        onSkip();
      case 'freeze':
        onFreeze();
      case 'note':
        onNoteAndMood();
      case 'edit':
        onEdit();
      case 'archive':
        onArchive();
    }
  }

  static String _fmt(double v) =>
      v.truncateToDouble() == v ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}
