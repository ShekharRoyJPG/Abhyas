import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/date_keys.dart';
import '../../../domain/engine/schedule_engine.dart';
import '../../../domain/models/habit.dart';

/// Month calendar displaying each day's [DayState] with both color and icon
/// so status is never conveyed by color alone (Sections 7 & 8).
class HabitMonthCalendar extends StatelessWidget {
  const HabitMonthCalendar({
    super.key,
    required this.habit,
    required this.logsByDate,
    required this.month,
    required this.todayKey,
    required this.onPreviousMonth,
    required this.onNextMonth,
    this.onTapDate,
  });

  final Habit habit;
  final Map<String, HabitLog> logsByDate;
  final DateTime month;
  final String todayKey;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<String>? onTapDate;

  @override
  Widget build(BuildContext context) {
    final daysInMonth = ScheduleEngine.daysInMonth(month.year, month.month);
    final firstDay = DateTime(month.year, month.month, 1);
    final leadingBlanks = (firstDay.weekday - DateTime.monday + 7) % 7;
    final habitColor = Color(habit.colorValue);
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: onPreviousMonth,
                  icon: const Icon(Icons.chevron_left),
                ),
                Text(
                  DateFormat.yMMMM().format(month),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                IconButton(
                  onPressed: onNextMonth,
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                for (final label in const ['M', 'T', 'W', 'T', 'F', 'S', 'S'])
                  Expanded(
                    child: Center(
                      child: Text(
                        label,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
              ),
              itemCount: leadingBlanks + daysInMonth,
              itemBuilder: (ctx, idx) {
                if (idx < leadingBlanks) return const SizedBox.shrink();
                final day = idx - leadingBlanks + 1;
                final dk = DateKeys.format(DateTime(month.year, month.month, day));
                final state = ScheduleEngine.evaluateDay(
                  habit: habit,
                  dateKey: dk,
                  todayKey: todayKey,
                  log: logsByDate[dk],
                );

                final (bg, icon) = switch (state) {
                  DayState.complete => (
                      habitColor.withValues(alpha: 0.25),
                      Icons.check,
                    ),
                  DayState.minimumComplete => (
                      habitColor.withValues(alpha: 0.14),
                      Icons.done,
                    ),
                  DayState.partial => (
                      scheme.tertiaryContainer,
                      Icons.timelapse,
                    ),
                  DayState.skipped => (
                      scheme.surfaceContainerHighest,
                      Icons.skip_next,
                    ),
                  DayState.frozen => (
                      Colors.lightBlue.withValues(alpha: 0.22),
                      Icons.ac_unit,
                    ),
                  DayState.missed => (
                      scheme.errorContainer.withValues(alpha: 0.5),
                      Icons.close,
                    ),
                  DayState.paused => (
                      scheme.surfaceContainerHighest,
                      Icons.pause,
                    ),
                  DayState.unscheduled || DayState.future => (
                      Colors.transparent,
                      null,
                    ),
                };

                return InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: onTapDate != null ? () => onTapDate!(dk) : null,
                  child: Container(
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$day',
                          style: Theme.of(ctx).textTheme.labelSmall,
                        ),
                        if (icon != null) Icon(icon, size: 11),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
