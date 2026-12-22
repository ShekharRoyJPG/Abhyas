import 'package:material_ui/material_ui.dart';

/// Curated const map of icon keys to Material [IconData] so Flutter icon
/// tree-shaking remains intact (Section 3).
abstract final class HabitIcons {
  static const Map<String, IconData> curated = {
    'check': Icons.check_circle_outline,
    'book': Icons.menu_book_outlined,
    'study': Icons.school_outlined,
    'timer': Icons.timer_outlined,
    'pomodoro': Icons.av_timer_outlined,
    'gym': Icons.fitness_center_outlined,
    'run': Icons.directions_run_outlined,
    'walk': Icons.directions_walk_outlined,
    'water': Icons.water_drop_outlined,
    'food': Icons.restaurant_outlined,
    'sleep': Icons.bedtime_outlined,
    'mind': Icons.self_improvement_outlined,
    'journal': Icons.edit_note_outlined,
    'code': Icons.code_outlined,
    'phone_off': Icons.phonelink_erase_outlined,
    'dnd': Icons.do_not_disturb_on_outlined,
    'list': Icons.checklist_outlined,
    'star': Icons.star_outline,
    'bolt': Icons.bolt_outlined,
    'target': Icons.track_changes_outlined,
    'heart': Icons.favorite_outline,
    'sun': Icons.wb_sunny_outlined,
    'moon': Icons.nights_stay_outlined,
    'calendar': Icons.calendar_today_outlined,
    'analytics': Icons.analytics_outlined,
    'home': Icons.home_outlined,
    'music': Icons.music_note_outlined,
    'money': Icons.savings_outlined,
    'language': Icons.translate_outlined,
    'coffee': Icons.local_cafe_outlined,
    'meds': Icons.medication_outlined,
    'clean': Icons.cleaning_services_outlined,
  };

  static const String emojiPrefix = 'emoji:';

  static bool isEmoji(String iconKey) => iconKey.startsWith(emojiPrefix);

  static String emojiChar(String iconKey) =>
      iconKey.substring(emojiPrefix.length);

  static IconData resolveIcon(String iconKey) =>
      curated[iconKey] ?? Icons.check_circle_outline;
}

/// Renders either a curated Material icon or an `emoji:<char>` badge.
class HabitIconBadge extends StatelessWidget {
  const HabitIconBadge({
    super.key,
    required this.iconKey,
    required this.color,
    this.size = 22,
  });

  final String iconKey;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (HabitIcons.isEmoji(iconKey)) {
      return Text(
        HabitIcons.emojiChar(iconKey),
        style: TextStyle(fontSize: size),
      );
    }
    return Icon(
      HabitIcons.resolveIcon(iconKey),
      color: color,
      size: size,
    );
  }
}
