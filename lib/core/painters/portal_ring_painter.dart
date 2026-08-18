import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// The glowing "holographic portal" disc that sits beneath the organ / body
/// hero art. Drawn in perspective (a flattened ellipse) with a segmented outer
/// ring, an accent sweep and a bright core. [rotation] (radians) lets the ring
/// spin slowly.
class PortalRingPainter extends CustomPainter {
  PortalRingPainter({required this.rotation, this.accent = AppColors.warn});

  final double rotation;
  final Color accent;

  static const double _flatten = 0.34; // vertical squash for perspective

  @override
  void paint(Canvas canvas, Size size) {
    final Offset c = Offset(size.width / 2, size.height / 2);
    final double rx = size.width * 0.46;
    final double ry = rx * _flatten;

    _paintHalo(canvas, c, rx, ry);
    _paintRing(canvas, c, rx, ry, radiusScale: 1.0, color: AppColors.portalInner, segments: 48);
    _paintRing(canvas, c, rx, ry, radiusScale: 0.82, color: AppColors.portalOuter, segments: 40);
    _paintAccentSweep(canvas, c, rx, ry);
    _paintInnerDisc(canvas, c, rx, ry);
  }

  void _paintHalo(Canvas canvas, Offset c, double rx, double ry) {
    canvas.drawOval(
      Rect.fromCenter(center: c, width: rx * 2.2, height: ry * 2.6),
      Paint()
        ..shader = RadialGradient(
          colors: <Color>[
            AppColors.portalInner.withValues(alpha: 0.35),
            AppColors.portalInner.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromCenter(center: c, width: rx * 2.2, height: ry * 2.6))
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );
  }

  void _paintRing(
    Canvas canvas,
    Offset c,
    double rx,
    double ry, {
    required double radiusScale,
    required Color color,
    required int segments,
  }) {
    final double sx = rx * radiusScale;
    final double sy = ry * radiusScale;
    final Paint tick = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.4
      ..color = color;
    for (int i = 0; i < segments; i++) {
      final double a = rotation + (i / segments) * math.pi * 2;
      final Offset inner = Offset(c.dx + sx * 0.9 * math.cos(a), c.dy + sy * 0.9 * math.sin(a));
      final Offset outer = Offset(c.dx + sx * math.cos(a), c.dy + sy * math.sin(a));
      tick.color = color.withValues(alpha: 0.35 + 0.4 * (0.5 + 0.5 * math.sin(a * 2)));
      canvas.drawLine(inner, outer, tick);
    }
  }

  void _paintAccentSweep(Canvas canvas, Offset c, double rx, double ry) {
    final Rect rect = Rect.fromCenter(center: c, width: rx * 2, height: ry * 2);
    canvas.drawArc(
      rect,
      rotation,
      math.pi * 0.55,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 3
        ..color = accent
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
  }

  void _paintInnerDisc(Canvas canvas, Offset c, double rx, double ry) {
    final Rect rect = Rect.fromCenter(center: c, width: rx * 1.2, height: ry * 1.2);
    canvas.drawOval(
      rect,
      Paint()
        ..shader = RadialGradient(
          colors: <Color>[
            AppColors.portalCore,
            AppColors.portalInner.withValues(alpha: 0.7),
            AppColors.portalOuter.withValues(alpha: 0.0),
          ],
          stops: const <double>[0.0, 0.4, 1.0],
        ).createShader(rect),
    );
    // Bright center dot.
    canvas.drawCircle(
      c,
      rx * 0.12,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.9)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
  }

  @override
  bool shouldRepaint(covariant PortalRingPainter old) =>
      old.rotation != rotation || old.accent != accent;
}

/// Convenience so callers don't have to import [polar] just to seed the ring.
double portalSeed() => math.Random().nextDouble() * math.pi;
