import 'dart:math' as math;

import 'package:flutter/painting.dart';

/// Small shared helpers for the custom painters (polar math, drawing text).

const double kDeg2Rad = math.pi / 180.0;

/// Point on a circle of [radius] around [center] at [angleRad] (canvas
/// convention: 0 = east, positive = clockwise).
Offset polar(Offset center, double radius, double angleRad) => Offset(
      center.dx + radius * math.cos(angleRad),
      center.dy + radius * math.sin(angleRad),
    );

/// Lays out and paints a text label centered at [position].
void paintCenteredText(
  Canvas canvas,
  String text,
  Offset position,
  TextStyle style, {
  double maxWidth = 200,
}) {
  final TextPainter tp = TextPainter(
    text: TextSpan(text: text, style: style),
    textAlign: TextAlign.center,
    textDirection: TextDirection.ltr,
  )..layout(maxWidth: maxWidth);
  tp.paint(canvas, position - Offset(tp.width / 2, tp.height / 2));
}

/// Samples a Catmull–Rom spline through [points] into a smooth [Path].
///
/// Produces the organic, wavy line seen in the medication chart without the
/// overshoot that naive cubic control points can introduce.
Path catmullRomPath(List<Offset> points, {double tension = 0.0}) {
  final Path path = Path();
  if (points.isEmpty) return path;
  path.moveTo(points.first.dx, points.first.dy);
  if (points.length < 3) {
    for (final Offset p in points.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    return path;
  }

  for (int i = 0; i < points.length - 1; i++) {
    final Offset p0 = i == 0 ? points[i] : points[i - 1];
    final Offset p1 = points[i];
    final Offset p2 = points[i + 1];
    final Offset p3 = i + 2 < points.length ? points[i + 2] : p2;

    final double f = (1 - tension) / 6.0;
    final Offset c1 = p1 + (p2 - p0) * f;
    final Offset c2 = p2 - (p3 - p1) * f;
    path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
  }
  return path;
}
