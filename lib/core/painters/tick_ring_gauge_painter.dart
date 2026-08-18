import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'painter_utils.dart';

/// Paints the radial "loading ring" gauge used for organ scores (Heart 76%,
/// Lungs 66%) and the immune-system strength (30%).
///
/// The dial is a ~280° arc (gap at the bottom) made of many radial ticks. Ticks
/// up to the animated value glow in [color]; the rest stay dim. A fixed marker
/// sits at the top (the "40" reference), numeric labels ring the dial, and a
/// bright needle points at the current value.
class TickRingGaugePainter extends CustomPainter {
  TickRingGaugePainter({
    required this.value,
    required this.animation,
    required this.color,
    this.tickCount = 68,
    this.labelColor = const Color(0xFF9A9DA6),
    this.showLabels = true,
  });

  /// Target fill, 0..1.
  final double value;

  /// Sweep animation progress, 0..1.
  final double animation;

  final Color color;
  final int tickCount;
  final Color labelColor;
  final bool showLabels;

  static const double _startDeg = 130;
  static const double _sweepDeg = 280;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset c = size.center(Offset.zero);
    final double r = size.shortestSide / 2;
    final double filled = (value * animation).clamp(0.0, 1.0);

    _paintBackglow(canvas, c, r, filled);
    _paintOuterRings(canvas, c, r);
    _paintTicks(canvas, c, r, filled);
    _paintInnerArc(canvas, c, r, filled);
    _paintCenterWell(canvas, c, r);
    _paintNeedle(canvas, c, r, filled);
    _paintTopMarker(canvas, c, r);
    if (showLabels) _paintScaleLabels(canvas, c, r);
  }

  void _paintBackglow(Canvas canvas, Offset c, double r, double filled) {
    if (filled <= 0) return;
    final double end = (_startDeg + _sweepDeg * filled) * kDeg2Rad;
    final Paint glow = Paint()
      ..shader = SweepGradient(
        startAngle: _startDeg * kDeg2Rad,
        endAngle: (_startDeg + _sweepDeg) * kDeg2Rad,
        colors: <Color>[color.withValues(alpha: 0.0), color.withValues(alpha: 0.55)],
        transform: GradientRotation(_startDeg * kDeg2Rad),
      ).createShader(Rect.fromCircle(center: c, radius: r))
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.5
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r * 0.82),
      _startDeg * kDeg2Rad,
      end - _startDeg * kDeg2Rad,
      false,
      glow,
    );
  }

  void _paintOuterRings(Canvas canvas, Offset c, double r) {
    final Paint ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = Colors.white.withValues(alpha: 0.06);
    canvas.drawCircle(c, r * 0.995, ring);
    canvas.drawCircle(c, r * 0.60, ring);
  }

  void _paintTicks(Canvas canvas, Offset c, double r, double filled) {
    final double outer = r * 0.95;
    final double innerActive = r * 0.66;
    final double innerIdle = r * 0.72;

    for (int i = 0; i < tickCount; i++) {
      final double t = i / (tickCount - 1);
      final double angle = (_startDeg + _sweepDeg * t) * kDeg2Rad;
      final bool active = t <= filled;
      final double inner = active ? innerActive : innerIdle;

      final Paint p = Paint()
        ..strokeCap = StrokeCap.round
        ..strokeWidth = active ? 3.0 : 2.0;

      if (active) {
        p.color = Color.lerp(color, Colors.white, 0.15 * math.sin(t * math.pi))!;
        p.maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.2);
      } else {
        p.color = Colors.white.withValues(alpha: 0.10);
      }
      canvas.drawLine(polar(c, inner, angle), polar(c, outer, angle), p);
    }
  }

  void _paintInnerArc(Canvas canvas, Offset c, double r, double filled) {
    if (filled <= 0) return;
    final Rect rect = Rect.fromCircle(center: c, radius: r * 0.63);
    canvas.drawArc(
      rect,
      _startDeg * kDeg2Rad,
      _sweepDeg * filled * kDeg2Rad,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 4
        ..shader = SweepGradient(
          startAngle: _startDeg * kDeg2Rad,
          endAngle: (_startDeg + _sweepDeg) * kDeg2Rad,
          colors: <Color>[color.withValues(alpha: 0.4), color, Colors.white],
          stops: const <double>[0.0, 0.7, 1.0],
          transform: GradientRotation(_startDeg * kDeg2Rad),
        ).createShader(rect)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
  }

  void _paintCenterWell(Canvas canvas, Offset c, double r) {
    canvas.drawCircle(
      c,
      r * 0.585,
      Paint()
        ..shader = RadialGradient(
          colors: <Color>[
            const Color(0xFF000000),
            const Color(0xFF0B0B0D),
            color.withValues(alpha: 0.08),
          ],
          stops: const <double>[0.0, 0.7, 1.0],
        ).createShader(Rect.fromCircle(center: c, radius: r * 0.585)),
    );
  }

  void _paintNeedle(Canvas canvas, Offset c, double r, double filled) {
    if (filled <= 0) return;
    final double angle = (_startDeg + _sweepDeg * filled) * kDeg2Rad;

    // A short pointer that lives in the ring band and points outward, so it
    // never crosses the big percentage sitting in the centre.
    final Offset tip = polar(c, r * 0.635, angle);
    final Offset base = polar(c, r * 0.46, angle);

    final Offset dir = Offset(math.cos(angle), math.sin(angle));
    final Offset perp = Offset(-dir.dy, dir.dx);
    final Path needle = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo((base + perp * 3.6).dx, (base + perp * 3.6).dy)
      ..lineTo((base - perp * 3.6).dx, (base - perp * 3.6).dy)
      ..close();

    canvas.drawPath(
      needle,
      Paint()
        ..color = Colors.white
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.0),
    );
    // A small colored hub at the needle's inner end for a finished look.
    canvas.drawCircle(base, 4, Paint()..color = color);
  }

  void _paintTopMarker(Canvas canvas, Offset c, double r) {
    final double topAngle = (_startDeg + _sweepDeg * 0.5) * kDeg2Rad; // 270° = top
    final Offset anchor = polar(c, r * 1.02, topAngle);
    final Path tri = Path()
      ..moveTo(anchor.dx - 6, anchor.dy - 8)
      ..lineTo(anchor.dx + 6, anchor.dy - 8)
      ..lineTo(anchor.dx, anchor.dy + 1)
      ..close();
    canvas.drawPath(tri, Paint()..color = const Color(0xFF54F08A));
    paintCenteredText(
      canvas,
      '40',
      Offset(anchor.dx, anchor.dy - 16),
      TextStyle(color: const Color(0xFF54F08A), fontSize: 11, fontWeight: FontWeight.w700),
    );
  }

  void _paintScaleLabels(Canvas canvas, Offset c, double r) {
    const Map<String, double> marks = <String, double>{
      '0': 0.0,
      '20': 0.25,
      '60': 0.75,
      '80': 1.0,
    };
    final TextStyle style = TextStyle(color: labelColor, fontSize: 11, fontWeight: FontWeight.w500);
    marks.forEach((String label, double t) {
      final double angle = (_startDeg + _sweepDeg * t) * kDeg2Rad;
      paintCenteredText(canvas, label, polar(c, r * 0.5, angle), style);
    });
  }

  @override
  bool shouldRepaint(covariant TickRingGaugePainter old) =>
      old.value != value || old.animation != animation || old.color != color;
}
