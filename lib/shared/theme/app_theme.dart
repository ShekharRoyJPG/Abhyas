import 'package:material_ui/material_ui.dart';
import '../../domain/models/enums.dart';
import 'theme_extensions.dart';

/// Builds Material 3 [ThemeData] matching the dark-teal Claude Design palette
/// (`#0E1014` canvas, `#171A21` card, `#242834` border, `#5EEAD4` accent)
/// while supporting Light, Dark, and pure-black AMOLED modes.
abstract final class AppTheme {
  static const Color defaultAccent = Color(0xFF8B5CF6);

  // Cosmic Purple Glassmorphic palette
  static const Color darkCanvas = Color(0xFF0A0618);
  static const Color darkCard = Color(0xFF16102C);
  static const Color darkBorder = Color(0xFF2B2152);
  static const Color darkRaised = Color(0xFF201840);
  static const Color darkText = Color(0xFFF5F3FF);
  static const Color darkMuted = Color(0xFFA59EC4);
  static const Color streakAmber = Color(0xFFF97316);
  static const Color darkOnTeal = Color(0xFF0F0824);

  static const Map<String, String> fontLabels = {
    'system': 'System Default',
    'inter': 'Inter (Sans)',
    'nunito': 'Nunito (Rounded)',
    'lora': 'Lora (Serif)',
    'jetbrains_mono': 'JetBrains Mono',
  };

  /// WCAG contrast ratio between two colors (`1.0` to `21.0`).
  static double contrastRatio(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    final lighter = la > lb ? la : lb;
    final darker = la > lb ? lb : la;
    return (lighter + 0.05) / (darker + 0.05);
  }

  /// Returns true when [background] fails WCAG AA (4.5:1) against [foreground].
  static bool failsWcagAa(Color background, Color foreground) =>
      contrastRatio(background, foreground) < 4.5;

  static String? resolveFontFamily(String key) => switch (key) {
        'system' => null,
        'inter' => 'Inter',
        'nunito' => 'Nunito',
        'lora' => 'Lora',
        'jetbrains_mono' => 'JetBrainsMono',
        _ => null,
      };

  static ThemeData build({
    required Brightness brightness,
    Color accentColor = defaultAccent,
    Color? primaryOverride,
    Color? backgroundOverride,
    bool isAmoled = false,
    CardStyle cardStyle = CardStyle.expanded,
    double cornerRadius = 16,
    String? fontFamily,
  }) {
    final effectiveBrightness = isAmoled ? Brightness.dark : brightness;
    final isDark = effectiveBrightness == Brightness.dark;

    var scheme = ColorScheme.fromSeed(
      seedColor: accentColor,
      brightness: effectiveBrightness,
    );

    final primaryColor = primaryOverride ?? accentColor;
    final onPrimaryColor =
        ThemeData.estimateBrightnessForColor(primaryColor) == Brightness.light
            ? darkOnTeal
            : Colors.white;

    if (isAmoled) {
      scheme = scheme.copyWith(
        primary: primaryColor,
        onPrimary: onPrimaryColor,
        surface: const Color(0xFF000000),
        onSurface: darkText,
        onSurfaceVariant: darkMuted,
        outline: const Color(0xFF1F2430),
        surfaceContainerLowest: const Color(0xFF000000),
        surfaceContainerLow: const Color(0xFF0A0A0A),
        surfaceContainer: const Color(0xFF0A0A0A),
        surfaceContainerHigh: const Color(0xFF121212),
        surfaceContainerHighest: const Color(0xFF1A1A1A),
      );
    } else if (isDark) {
      scheme = scheme.copyWith(
        primary: primaryColor,
        onPrimary: onPrimaryColor,
        primaryContainer: primaryColor.withValues(alpha: 0.18),
        onPrimaryContainer: primaryColor,
        surface: darkCanvas,
        onSurface: darkText,
        onSurfaceVariant: darkMuted,
        outline: darkBorder,
        outlineVariant: darkBorder,
        surfaceContainerLowest: darkCanvas,
        surfaceContainerLow: darkCard,
        surfaceContainer: darkCard,
        surfaceContainerHigh: darkRaised,
        surfaceContainerHighest: darkRaised,
      );
    } else if (primaryOverride != null) {
      scheme = scheme.copyWith(primary: primaryOverride);
    }

    if (!isAmoled && backgroundOverride != null) {
      final onBg = ThemeData.estimateBrightnessForColor(backgroundOverride) ==
              Brightness.dark
          ? Colors.white
          : Colors.black;
      scheme = scheme.copyWith(
        surface: backgroundOverride,
        onSurface: onBg,
      );
    }

    final radius = cornerRadius.clamp(0.0, 32.0);
    final borderColor = isAmoled
        ? const Color(0xFF1F2430)
        : (isDark ? darkBorder : scheme.outlineVariant);
    final cardColor = isAmoled
        ? const Color(0xFF0A0A0A)
        : (isDark ? darkCard : scheme.surfaceContainerLow);

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(color: borderColor, width: 1),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: effectiveBrightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: isAmoled
          ? const Color(0xFF000000)
          : (backgroundOverride ?? scheme.surface),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        color: cardColor,
        shape: shape,
      ),
      dividerTheme: DividerThemeData(color: borderColor, thickness: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: isDark,
        fillColor: isDark ? darkCanvas : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: onPrimaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      extensions: [
        HabitThemeExtension(
          cardStyle: cardStyle,
          cornerRadius: radius,
          isAmoled: isAmoled,
        ),
      ],
    );
  }
}
