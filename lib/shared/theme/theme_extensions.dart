import 'package:material_ui/material_ui.dart';
import '../../domain/models/enums.dart';

/// ThemeExtension driving card density, corner radius, and AMOLED surface flags.
@immutable
class HabitThemeExtension extends ThemeExtension<HabitThemeExtension> {
  const HabitThemeExtension({
    required this.cardStyle,
    required this.cornerRadius,
    required this.isAmoled,
  });

  final CardStyle cardStyle;
  final double cornerRadius;
  final bool isAmoled;

  static const HabitThemeExtension defaults = HabitThemeExtension(
    cardStyle: CardStyle.expanded,
    cornerRadius: 16,
    isAmoled: false,
  );

  @override
  HabitThemeExtension copyWith({
    CardStyle? cardStyle,
    double? cornerRadius,
    bool? isAmoled,
  }) {
    return HabitThemeExtension(
      cardStyle: cardStyle ?? this.cardStyle,
      cornerRadius: cornerRadius ?? this.cornerRadius,
      isAmoled: isAmoled ?? this.isAmoled,
    );
  }

  @override
  HabitThemeExtension lerp(
    covariant ThemeExtension<HabitThemeExtension>? other,
    double t,
  ) {
    if (other is! HabitThemeExtension) return this;
    return HabitThemeExtension(
      cardStyle: t < 0.5 ? cardStyle : other.cardStyle,
      cornerRadius: lerpDouble(cornerRadius, other.cornerRadius, t),
      isAmoled: t < 0.5 ? isAmoled : other.isAmoled,
    );
  }

  static double lerpDouble(double a, double b, double t) => a + (b - a) * t;
}
