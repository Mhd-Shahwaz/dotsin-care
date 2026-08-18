import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Paints a horizontal DNA double-helix used inside the "Hyperprolactinemia
/// Score" card. Two phase-shifted sine strands with connecting rungs; [phase]
/// animates the twist.
class DnaHelixPainter extends CustomPainter {
  DnaHelixPainter({
    required this.phase,
    this.strandA = const Color(0xFF3FA9F5),
    this.strandB = const Color(0xFF8E7BFF),
    this.turns = 3.2,
  });

  final double phase;
  final Color strandA;
  final Color strandB;
  final double turns;

  @override
  void paint(Canvas canvas, Size size) {
    final double midY = size.height / 2;
    final double amp = size.height * 0.32;
    const int samples = 60;

    final List<Offset> a = <Offset>[];
    final List<Offset> b = <Offset>[];
    for (int i = 0; i <= samples; i++) {
      final double t = i / samples;
      final double x = t * size.width;
      final double angle = t * turns * math.pi * 2 + phase;
      a.add(Offset(x, midY + math.sin(angle) * amp));
      b.add(Offset(x, midY + math.sin(angle + math.pi) * amp));
    }

    // Rungs.
    final Paint rung = Paint()..strokeWidth = 1.4;
    for (int i = 0; i <= samples; i += 3) {
      final double t = i / samples;
      final double depth = 0.5 + 0.5 * math.sin(t * turns * math.pi * 2 + phase);
      rung.color = Color.lerp(strandB, strandA, depth)!.withValues(alpha: 0.25 + depth * 0.5);
      canvas.drawLine(a[i], b[i], rung);
    }

    _strand(canvas, a, strandA);
    _strand(canvas, b, strandB);

    // Nucleotide nodes.
    for (int i = 0; i <= samples; i += 3) {
      final double t = i / samples;
      final double depth = 0.5 + 0.5 * math.sin(t * turns * math.pi * 2 + phase);
      final double rA = 1.6 + depth * 2.2;
      final double rB = 1.6 + (1 - depth) * 2.2;
      canvas.drawCircle(a[i], rA, Paint()..color = strandA.withValues(alpha: 0.9));
      canvas.drawCircle(b[i], rB, Paint()..color = strandB.withValues(alpha: 0.9));
    }
  }

  void _strand(Canvas canvas, List<Offset> pts, Color color) {
    final Path path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final Offset p in pts.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..color = color
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
    );
  }

  @override
  bool shouldRepaint(covariant DnaHelixPainter old) => old.phase != phase;
}
