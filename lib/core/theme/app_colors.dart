import 'package:flutter/material.dart';

/// Central color palette for the Health Data Hub.
///
/// The design is a dark, "holographic" medical dashboard where each health
/// area (heart, lungs, immune system…) carries its own accent hue that tints
/// the background glow and the gauges. Neutral surfaces stay constant; accents
/// are supplied per-section via [AppColors] statics or the data models.
abstract final class AppColors {
  // ── Base surfaces ────────────────────────────────────────────────────────
  static const Color background = Color(0xFF050506);
  static const Color surface = Color(0xFF121214);
  static const Color surfaceHigh = Color(0xFF1B1B1E);
  static const Color surfaceLow = Color(0xFF0C0C0E);

  static const Color hairline = Color(0x1FFFFFFF); // subtle 12% white border
  static const Color hairlineStrong = Color(0x33FFFFFF);

  // ── Text ─────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFF4F5F7);
  static const Color textSecondary = Color(0xFFB7BAC2);
  static const Color textMuted = Color(0xFF7C808B);
  static const Color textFaint = Color(0xFF54575F);

  // ── Semantic accents ─────────────────────────────────────────────────────
  static const Color good = Color(0xFF29D06A); // strengths / healthy
  static const Color goodBright = Color(0xFF54F08A);
  static const Color bad = Color(0xFFF0453E); // weakness / risk
  static const Color badBright = Color(0xFFFF5C55);
  static const Color warn = Color(0xFFF5A623); // moderate
  static const Color warnBright = Color(0xFFFFC24B);
  static const Color info = Color(0xFF2E86F2); // portal / blue

  // Gauge segment ramp (very low → very high) used by the speedometer.
  static const List<Color> ramp = <Color>[
    Color(0xFFF0453E), // very low  (red)
    Color(0xFFF5A623), // low       (orange)
    Color(0xFFE6D51E), // moderate  (yellow)
    Color(0xFFAFD62B), // optimal   (lime)
    Color(0xFF5FC33B), // high      (green)
    Color(0xFF23B24B), // very high (deep green)
  ];

  // Portal ring blues.
  static const Color portalCore = Color(0xFFCDE8FF);
  static const Color portalInner = Color(0xFF2E86F2);
  static const Color portalOuter = Color(0xFF0B2E63);

  /// Builds a soft radial "aura" background gradient tinted by [accent].
  static RadialGradient aura(Color accent) => RadialGradient(
    center: const Alignment(0, -0.55),
    radius: 1.15,
    colors: <Color>[
      Color.lerp(background, accent, 0.28)!,
      Color.lerp(background, accent, 0.10)!,
      background,
    ],
    stops: const <double>[0.0, 0.45, 1.0],
  );
}
