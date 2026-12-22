import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

const Color kCosmicViolet = Color(0xFF8B5CF6);
const Color kCosmicGlow = Color(0xFFA855F7);
const Color kCosmicDeep = Color(0xFF6D28D9);

/// Layered fantasy night background image with dark navy overlay and subtle purple gradient.
class CosmicBackground extends StatelessWidget {
  const CosmicBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (!isDark) {
      return child;
    }
    final isAmoled = Theme.of(context).scaffoldBackgroundColor == Colors.black;
    if (isAmoled) {
      return ColoredBox(color: Colors.black, child: child);
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/images/cosmic_night_bg.jpg',
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          errorBuilder: (_, _, _) => const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0E0822),
                  Color(0xFF090516),
                  Color(0xFF120B2A),
                ],
              ),
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.0, 0.28, 0.65, 1.0],
              colors: [
                const Color(0xFF0B071C).withValues(alpha: 0.26),
                const Color(0xFF0C0720).withValues(alpha: 0.56),
                const Color(0xFF090516).withValues(alpha: 0.80),
                const Color(0xFF080514).withValues(alpha: 0.72),
              ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}

/// Translucent dark-purple glass card with subtle border and optional glow.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.borderRadius = 20,
    this.glow = false,
    this.color,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool glow;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = color ??
        (isDark
            ? const Color(0xFF140E2A).withValues(alpha: 0.76)
            : scheme.surfaceContainerLow);
    final borderColor = isDark
        ? (glow
            ? kCosmicGlow.withValues(alpha: 0.34)
            : Colors.white.withValues(alpha: 0.11))
        : scheme.outlineVariant;

    final box = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: glow && isDark
            ? [
                BoxShadow(
                  color: kCosmicViolet.withValues(alpha: 0.22),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: borderColor, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: onTap == null
            ? Padding(padding: padding, child: child)
            : InkWell(
                onTap: onTap,
                child: Padding(padding: padding, child: child),
              ),
      ),
    );
    return box;
  }
}

/// Circular translucent header icon button.
class CosmicCircleButton extends StatelessWidget {
  const CosmicCircleButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.size = 40,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    final btn = Material(
      color: isDark
          ? Colors.white.withValues(alpha: 0.07)
          : scheme.surfaceContainerHighest,
      shape: CircleBorder(
        side: BorderSide(
          color: isDark
              ? Colors.white.withValues(alpha: 0.10)
              : scheme.outlineVariant,
        ),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(icon, size: 20, color: scheme.onSurface),
        ),
      ),
    );
    return tooltip == null ? btn : Tooltip(message: tooltip!, child: btn);
  }
}

/// Glowing violet gradient pill CTA button (`+ New Habit` / `+ Add Habit`).
class CosmicPillButton extends StatelessWidget {
  const CosmicPillButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [kCosmicGlow, kCosmicViolet, kCosmicDeep],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: kCosmicViolet.withValues(alpha: 0.48),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(28),
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: 20),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Subtle crescent moon & starry night sky painter for the Today hero header.
class HeroNightSkyPainter extends CustomPainter {
  const HeroNightSkyPainter({required this.accent});

  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final glowPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.62, -0.35),
        radius: 0.85,
        colors: [
          accent.withValues(alpha: 0.28),
          accent.withValues(alpha: 0.08),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, glowPaint);

    // Subtle twinkling stars
    final starPaint = Paint()..color = Colors.white.withValues(alpha: 0.45);
    const stars = [
      Offset(0.18, 0.18),
      Offset(0.32, 0.10),
      Offset(0.48, 0.22),
      Offset(0.55, 0.12),
      Offset(0.76, 0.16),
      Offset(0.88, 0.28),
      Offset(0.42, 0.36),
      Offset(0.92, 0.14),
    ];
    for (var i = 0; i < stars.length; i++) {
      final p = Offset(stars[i].dx * size.width, stars[i].dy * size.height);
      canvas.drawCircle(p, i.isEven ? 1.4 : 0.9, starPaint);
    }

    // Soft glowing crescent moon on the right
    final moonCenter = Offset(size.width * 0.68, size.height * 0.44);
    final moonRadius = math.min(size.width, size.height) * 0.14;
    if (moonRadius > 4) {
      final halo = Paint()
        ..color = const Color(0xFFFDE68A).withValues(alpha: 0.14)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);
      canvas.drawCircle(moonCenter, moonRadius * 1.4, halo);

      final moonPath = Path.combine(
        PathOperation.difference,
        Path()
          ..addOval(Rect.fromCircle(center: moonCenter, radius: moonRadius)),
        Path()
          ..addOval(
            Rect.fromCircle(
              center: moonCenter.translate(moonRadius * 0.42, -moonRadius * 0.16),
              radius: moonRadius * 0.88,
            ),
          ),
      );
      canvas.drawPath(
        moonPath,
        Paint()..color = const Color(0xFFFEF3C7).withValues(alpha: 0.85),
      );
    }
  }

  @override
  bool shouldRepaint(covariant HeroNightSkyPainter oldDelegate) =>
      oldDelegate.accent != accent;
}

/// Smooth glowing sparkline curve used in the Stats execution score card.
class MiniSparklinePainter extends CustomPainter {
  const MiniSparklinePainter({
    required this.values,
    required this.color,
  });

  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final path = Path();
    final stepX = size.width / (values.length - 1);
    final points = <Offset>[];
    for (var i = 0; i < values.length; i++) {
      final clamped = values[i].clamp(0.0, 1.0);
      final x = i * stepX;
      final y = size.height - (clamped * (size.height - 8)) - 4;
      points.add(Offset(x, y));
    }

    path.moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final curr = points[i];
      final midX = (prev.dx + curr.dx) / 2;
      path.cubicTo(midX, prev.dy, midX, curr.dy, curr.dx, curr.dy);
    }

    final glow = Paint()
      ..color = color.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawPath(path, glow);

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(covariant MiniSparklinePainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.color != color;
}
