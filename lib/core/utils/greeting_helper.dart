/// Pure-Dart greeting generator based on local time of day and season.
abstract final class GreetingHelper {
  static String timeGreeting(int hour) {
    if (hour >= 5 && hour < 12) return 'Good morning';
    if (hour >= 12 && hour < 17) return 'Good afternoon';
    if (hour >= 17 && hour < 21) return 'Good evening';
    return 'Good night';
  }

  static String seasonLabel(int month) {
    return switch (month) {
      12 || 1 || 2 => 'Winter',
      3 || 4 || 5 => 'Spring',
      6 || 7 || 8 => 'Summer',
      _ => 'Autumn',
    };
  }

  static String seasonNote(int month) {
    return switch (month) {
      12 || 1 || 2 => 'Crisp winter focus',
      3 || 4 || 5 => 'Fresh spring momentum',
      6 || 7 || 8 => 'Steady summer discipline',
      _ => 'Calm autumn focus',
    };
  }

  static ({String headline, String subtitle}) build(
    DateTime now, {
    String? userName,
  }) {
    final base = timeGreeting(now.hour);
    final trimmed = userName?.trim() ?? '';
    final headline = trimmed.isEmpty ? base : '$base, $trimmed';
    final season = seasonLabel(now.month);
    final note = seasonNote(now.month);
    return (
      headline: headline,
      subtitle: '$season · $note',
    );
  }
}
