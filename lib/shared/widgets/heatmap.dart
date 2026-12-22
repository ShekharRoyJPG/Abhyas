import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_keys.dart';

/// Fast, horizontally scrollable contribution heatmap rendered via
/// [CustomPainter] inside a [RepaintBoundary] (Sections 3, 7, 13).
class ContributionHeatmap extends StatelessWidget {
  const ContributionHeatmap({
    super.key,
    required this.valuesByDate,
    required this.endDateKey,
    required this.baseColor,
    this.weeks = 52,
    this.cellSize = 12,
    this.cellGap = 3,
    this.weekStartsOn = DateTime.monday,
  });

  /// Intensity `[0.0, 1.0]` keyed by `yyyy-MM-dd`.
  final Map<String, double> valuesByDate;
  final String endDateKey;
  final Color baseColor;
  final int weeks;
  final double cellSize;
  final double cellGap;
  final int weekStartsOn;

  @override
  Widget build(BuildContext context) {
    final endDt = DateKeys.parse(endDateKey);
    final endWeekdayOffset = (endDt.weekday - weekStartsOn + 7) % 7;
    final currentWeekStart = DateTime(
      endDt.year,
      endDt.month,
      endDt.day - endWeekdayOffset,
    );
    final firstWeekStart = DateTime(
      currentWeekStart.year,
      currentWeekStart.month,
      currentWeekStart.day - (weeks - 1) * 7,
    );

    final width = weeks * (cellSize + cellGap) - cellGap;
    final height = 7 * (cellSize + cellGap) - cellGap;
    final emptyColor = Theme.of(context).colorScheme.surfaceContainerHighest;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      reverse: true,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(width, height),
          painter: _HeatmapPainter(
            firstWeekStart: firstWeekStart,
            endDateKey: endDateKey,
            weeks: weeks,
            cellSize: cellSize,
            cellGap: cellGap,
            valuesByDate: valuesByDate,
            baseColor: baseColor,
            emptyColor: emptyColor,
          ),
        ),
      ),
    );
  }
}

class _HeatmapPainter extends CustomPainter {
  _HeatmapPainter({
    required this.firstWeekStart,
    required this.endDateKey,
    required this.weeks,
    required this.cellSize,
    required this.cellGap,
    required this.valuesByDate,
    required this.baseColor,
    required this.emptyColor,
  });

  final DateTime firstWeekStart;
  final String endDateKey;
  final int weeks;
  final double cellSize;
  final double cellGap;
  final Map<String, double> valuesByDate;
  final Color baseColor;
  final Color emptyColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final radius = Radius.circular((cellSize * 0.25).clamp(2, 4));

    for (var w = 0; w < weeks; w++) {
      for (var d = 0; d < 7; d++) {
        final dt = DateTime(
          firstWeekStart.year,
          firstWeekStart.month,
          firstWeekStart.day + w * 7 + d,
        );
        final key = DateKeys.format(dt);
        if (key.compareTo(endDateKey) > 0) continue;

        final intensity = (valuesByDate[key] ?? 0.0).clamp(0.0, 1.0);
        paint.color = intensity <= 0
            ? emptyColor
            : baseColor.withValues(alpha: 0.22 + intensity * 0.78);

        final left = w * (cellSize + cellGap);
        final top = d * (cellSize + cellGap);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(left, top, cellSize, cellSize),
            radius,
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _HeatmapPainter oldDelegate) {
    return oldDelegate.valuesByDate != valuesByDate ||
        oldDelegate.endDateKey != endDateKey ||
        oldDelegate.baseColor != baseColor ||
        oldDelegate.emptyColor != emptyColor;
  }
}
