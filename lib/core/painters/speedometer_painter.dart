import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'painter_utils.dart';

/// Paints the half-circle "risk meter" on the metric-detail screen (Mentzer).
///
/// A 180° arc split into six colored segments (VERY LOW → VERY HIGH) with the
/// segment labels ringed outside it and a tapered needle, pivoting on a white
/// knob, that animates to the metric's normalized value.
class SpeedometerPainter extends CustomPainter {
  SpeedometerPainter({
    required this.value,
    required this.animation,
    this.segments = const <Color>[
      Color(0xFFF0453E),
      Color(0xFFFF8A6B),
      Color(0xFFE6D51E),
      Color(0xFFAFD62B),
      Color(0xFF5FC33B),
      Color(0xFF23B24B),
    ],
    this.labels = const <String>[
      'VERY LOW',
      'LOW',
      'MODERATE',
      'OPTIAL',
      'HIGH',
      'VERY HIGH',
    ],
  });

  /// Normalized value 0..1.
  final double value;

  /// Needle animation progress 0..1.
  final double animation;
  final List<Color> segments;
  final List<String> labels;

  static const double _startDeg = 180; // left
  static const double _sweepDeg = 180; // over the top to the right

  @override
  void paint(Canvas canvas, Size size) {
    // Pivot at the horizontal center, near the bottom of the arc box.
    final Offset pivot = Offset(size.width / 2, size.height * 0.86);
    final double radius = math.min(size.width / 2, size.height * 0.82) * 0.94;
    final double thickness = radius * 0.22;

    _paintTrackShadow(canvas, pivot, radius, thickness);
    _paintSegments(canvas, pivot, radius, thickness);
    _paintSegmentLabels(canvas, pivot, radius + thickness * 0.6);
    _paintNeedle(canvas, pivot, radius, thickness);
  }

  void _paintTrackShadow(Canvas canvas, Offset pivot, double radius, double thickness) {
    canvas.drawArc(
      Rect.fromCircle(center: pivot, radius: radius),
      _startDeg * kDeg2Rad,
      _sweepDeg * kDeg2Rad,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = thickness + 8
        ..color = Colors.black.withValues(alpha: 0.6)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );
  }

  void _paintSegments(Canvas canvas, Offset pivot, double radius, double thickness) {
    final int n = segments.length;
    const double gapDeg = 1.5;
    final double segDeg = (_sweepDeg - gapDeg * (n - 1)) / n;
    final Rect rect = Rect.fromCircle(center: pivot, radius: radius);

    for (int i = 0; i < n; i++) {
      final double start = _startDeg + i * (segDeg + gapDeg);
      final Color base = segments[i];
      // Inner darkening → outer saturation gives the glassy segment look.
      canvas.drawArc(
        rect,
        start * kDeg2Rad,
        segDeg * kDeg2Rad,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.butt
          ..strokeWidth = thickness
          ..shader = RadialGradient(
            colors: <Color>[base.withValues(alpha: 0.15), base, base],
            stops: const <double>[0.0, 0.75, 1.0],
          ).createShader(rect),
      );
      // Bright outer rim highlight.
      canvas.drawArc(
        Rect.fromCircle(center: pivot, radius: radius + thickness * 0.42),
        start * kDeg2Rad,
        segDeg * kDeg2Rad,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = base.withValues(alpha: 0.9)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
      );
    }
  }

  void _paintSegmentLabels(Canvas canvas, Offset pivot, double labelRadius) {
    final int n = labels.length;
    final double segDeg = _sweepDeg / n;
    const TextStyle style = TextStyle(
      color: AppColors.textSecondary,
      fontSize: 10,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    );
    for (int i = 0; i < n; i++) {
      final double mid = _startDeg + segDeg * (i + 0.5);
      final Offset pos = polar(pivot, labelRadius + 12, mid * kDeg2Rad);
      paintCenteredText(canvas, labels[i], pos, style, maxWidth: 70);
    }
  }

  void _paintNeedle(Canvas canvas, Offset pivot, double radius, double thickness) {
    final double v = (value * animation).clamp(0.0, 1.0);
    final double angle = (_startDeg + _sweepDeg * v) * kDeg2Rad;
    final Offset tip = polar(pivot, radius + thickness * 0.15, angle);

    final Offset dir = Offset(math.cos(angle), math.sin(angle));
    final Offset perp = Offset(-dir.dy, dir.dx);
    final double halfBase = 9;
    final Path needle = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo((pivot + perp * halfBase).dx, (pivot + perp * halfBase).dy)
      ..lineTo((pivot - perp * halfBase).dx, (pivot - perp * halfBase).dy)
      ..close();

    canvas.drawPath(
      needle,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: <Color>[Colors.grey.shade600, Colors.white],
        ).createShader(Rect.fromCircle(center: pivot, radius: radius)),
    );

    // Pivot knob.
    canvas.drawCircle(pivot, halfBase + 7, Paint()..color = const Color(0xFF1A1A1D));
    canvas.drawCircle(pivot, halfBase + 3, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant SpeedometerPainter old) =>
      old.value != value || old.animation != animation;
}
