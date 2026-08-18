import 'package:flutter/material.dart';

/// Paints a stylised, holographic human body (no body photo ships in the
/// asset pack, so the "phenotype" hero is drawn procedurally). The figure is
/// built from glowing capsules + a head, with a soft aura and a faint core line
/// suggesting the spine. [pulse] (0..1) breathes the glow.
class HumanBodyPainter extends CustomPainter {
  HumanBodyPainter({required this.pulse, this.glow = const Color(0xFF35D6C9)});

  final double pulse;
  final Color glow;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cx = w / 2;
    final double u = h / 100; // vertical unit

    final double aura = 0.55 + 0.2 * pulse;

    // Aura behind the figure.
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, h * 0.5), width: w * 0.7, height: h * 0.92),
      Paint()
        ..shader = RadialGradient(
          colors: <Color>[glow.withValues(alpha: 0.22 * aura), glow.withValues(alpha: 0.0)],
        ).createShader(Rect.fromCenter(center: Offset(cx, h * 0.5), width: w * 0.7, height: h * 0.92))
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24),
    );

    final Paint limb = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..color = glow.withValues(alpha: 0.5);
    final Paint limbGlow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..color = glow.withValues(alpha: 0.30 * aura)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    void capsule(Offset a, Offset b, double thickness) {
      limbGlow.strokeWidth = thickness + 8;
      canvas.drawLine(a, b, limbGlow);
      limb.strokeWidth = thickness;
      canvas.drawLine(a, b, limb);
    }

    // Head.
    final Offset head = Offset(cx, 9 * u);
    final double headR = 5.2 * u;
    canvas.drawCircle(head, headR + 6, Paint()
      ..color = glow.withValues(alpha: 0.25 * aura)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8));
    canvas.drawCircle(head, headR, Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..color = glow.withValues(alpha: 0.6));
    canvas.drawCircle(head, headR, Paint()
      ..shader = RadialGradient(
        colors: <Color>[glow.withValues(alpha: 0.28), glow.withValues(alpha: 0.05)],
      ).createShader(Rect.fromCircle(center: head, radius: headR)));

    // Neck + torso.
    final Offset neck = Offset(cx, 15 * u);
    final Offset shoulderL = Offset(cx - 11 * u, 20 * u);
    final Offset shoulderR = Offset(cx + 11 * u, 20 * u);
    final Offset hipL = Offset(cx - 7 * u, 52 * u);
    final Offset hipR = Offset(cx + 7 * u, 52 * u);

    capsule(neck, Offset(cx, 19 * u), 4.5 * u);

    // Torso as a filled tapered path with glowing edge.
    final Path torso = Path()
      ..moveTo(shoulderL.dx, shoulderL.dy)
      ..lineTo(shoulderR.dx, shoulderR.dy)
      ..lineTo(hipR.dx, hipR.dy)
      ..lineTo(hipL.dx, hipL.dy)
      ..close();
    canvas.drawPath(
      torso,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[glow.withValues(alpha: 0.30), glow.withValues(alpha: 0.10)],
        ).createShader(torso.getBounds()),
    );
    canvas.drawPath(
      torso,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round
        ..color = glow.withValues(alpha: 0.55),
    );

    // Spine line.
    canvas.drawLine(neck, Offset(cx, 52 * u), Paint()
      ..strokeWidth = 1.4
      ..color = glow.withValues(alpha: 0.4));

    // Arms.
    capsule(shoulderL, Offset(cx - 15 * u, 36 * u), 3.4 * u);
    capsule(Offset(cx - 15 * u, 36 * u), Offset(cx - 15.5 * u, 52 * u), 2.8 * u);
    capsule(shoulderR, Offset(cx + 15 * u, 36 * u), 3.4 * u);
    capsule(Offset(cx + 15 * u, 36 * u), Offset(cx + 15.5 * u, 52 * u), 2.8 * u);

    // Legs.
    capsule(hipL, Offset(cx - 6 * u, 74 * u), 4.2 * u);
    capsule(Offset(cx - 6 * u, 74 * u), Offset(cx - 6.5 * u, 95 * u), 3.4 * u);
    capsule(hipR, Offset(cx + 6 * u, 74 * u), 4.2 * u);
    capsule(Offset(cx + 6 * u, 74 * u), Offset(cx + 6.5 * u, 95 * u), 3.4 * u);

    // Heart hotspot glow (upper-left chest) to hint at the "conditions".
    canvas.drawCircle(
      Offset(cx - 3 * u, 28 * u),
      3 * u,
      Paint()
        ..color = const Color(0xFFFF5C55).withValues(alpha: 0.5 + 0.4 * pulse)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
  }

  @override
  bool shouldRepaint(covariant HumanBodyPainter old) => old.pulse != pulse || old.glow != glow;
}
