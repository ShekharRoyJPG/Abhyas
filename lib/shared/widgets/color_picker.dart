import 'package:material_ui/material_ui.dart';

/// Curated palette + custom hex input for habit and pillar colors (Section 7).
class HabitColorPicker extends StatefulWidget {
  const HabitColorPicker({
    super.key,
    required this.selectedColor,
    required this.onChanged,
  });

  final Color selectedColor;
  final ValueChanged<Color> onChanged;

  static const List<Color> palette = [
    Color(0xFF5EEAD4), // Teal (Claude Design default)
    Color(0xFFFBBF24), // Amber
    Color(0xFFA5B4FC), // Soft Indigo
    Color(0xFFF9A8D4), // Pink
    Color(0xFF86EFAC), // Mint Green
    Color(0xFFFCA5A5), // Coral Red
    Color(0xFF4F46E5), // Deep Indigo
    Color(0xFF3B82F6), // Blue
    Color(0xFFF97316), // Orange
    Color(0xFFEF4444), // Red
  ];

  @override
  State<HabitColorPicker> createState() => _HabitColorPickerState();
}

class _HabitColorPickerState extends State<HabitColorPicker> {
  late final TextEditingController _hexController;

  @override
  void initState() {
    super.initState();
    _hexController = TextEditingController(
      text: _toHex(widget.selectedColor),
    );
  }

  @override
  void didUpdateWidget(covariant HabitColorPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedColor != widget.selectedColor) {
      final hex = _toHex(widget.selectedColor);
      if (_hexController.text.toUpperCase() != hex) {
        _hexController.text = hex;
      }
    }
  }

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  static String _toHex(Color c) =>
      c.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final color in HabitColorPicker.palette)
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => widget.onChanged(color),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: widget.selectedColor.toARGB32() == color.toARGB32()
                        ? Border.all(
                            color: Theme.of(context).colorScheme.onSurface,
                            width: 2.5,
                          )
                        : null,
                  ),
                  child: widget.selectedColor.toARGB32() == color.toARGB32()
                      ? const Icon(Icons.check, color: Colors.white, size: 18)
                      : null,
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 180,
          child: TextField(
            controller: _hexController,
            decoration: const InputDecoration(
              labelText: 'Custom Hex',
              prefixText: '#',
              isDense: true,
              border: OutlineInputBorder(),
            ),
            maxLength: 6,
            onChanged: (raw) {
              final clean = raw.trim();
              if (clean.length == 6) {
                final parsed = int.tryParse('FF$clean', radix: 16);
                if (parsed != null) {
                  widget.onChanged(Color(parsed));
                }
              }
            },
          ),
        ),
      ],
    );
  }
}
