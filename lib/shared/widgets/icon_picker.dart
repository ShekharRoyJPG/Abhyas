import 'package:material_ui/material_ui.dart';
import 'habit_icons.dart';

/// Curated icon + quick emoji picker (Section 7).
class HabitIconPicker extends StatelessWidget {
  const HabitIconPicker({
    super.key,
    required this.selectedKey,
    required this.accentColor,
    required this.onChanged,
  });

  final String selectedKey;
  final Color accentColor;
  final ValueChanged<String> onChanged;

  static const List<String> _quickEmojis = [
    '📚',
    '🏋️',
    '💧',
    '🧘',
    '😴',
    '🎯',
    '🔥',
    '📵',
    '✍️',
    '🥗',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final entry in HabitIcons.curated.entries)
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => onChanged(entry.key),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: selectedKey == entry.key
                        ? accentColor.withValues(alpha: 0.18)
                        : Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(10),
                    border: selectedKey == entry.key
                        ? Border.all(color: accentColor, width: 2)
                        : null,
                  ),
                  child: Icon(entry.value, color: accentColor, size: 22),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final emoji in _quickEmojis)
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => onChanged('${HabitIcons.emojiPrefix}$emoji'),
                child: Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selectedKey == '${HabitIcons.emojiPrefix}$emoji'
                        ? accentColor.withValues(alpha: 0.18)
                        : Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(10),
                    border: selectedKey == '${HabitIcons.emojiPrefix}$emoji'
                        ? Border.all(color: accentColor, width: 2)
                        : null,
                  ),
                  child: Text(emoji, style: const TextStyle(fontSize: 20)),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
