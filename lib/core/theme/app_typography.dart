import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography scale.
///
/// The Figma pairs a wide "techy" display face for headings, gauge numbers and
/// section tags with a clean humanist sans for body copy. We approximate them
/// with Google Fonts: [Orbitron] for display/numerics and [Poppins] for text.
abstract final class AppTypography {
  static TextStyle _display(double size, {FontWeight weight = FontWeight.w700, Color? color, double? spacing}) =>
      GoogleFonts.orbitron(
        fontSize: size,
        fontWeight: weight,
        letterSpacing: spacing ?? 0.5,
        height: 1.05,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle _body(double size, {FontWeight weight = FontWeight.w400, Color? color, double height = 1.4}) =>
      GoogleFonts.poppins(
        fontSize: size,
        fontWeight: weight,
        height: height,
        color: color ?? AppColors.textPrimary,
      );

  // Display / headings.
  static TextStyle get screenTitle => _display(20, weight: FontWeight.w600);
  static TextStyle get sectionTitle => _display(21, weight: FontWeight.w700, spacing: 0.2);
  static TextStyle get sectionTitleLg => _display(24, weight: FontWeight.w700);
  static TextStyle get tag => _display(13, weight: FontWeight.w600, spacing: 1.2);

  // Numerics (gauges / metric values).
  static TextStyle get gaugeValue => _display(46, weight: FontWeight.w700);
  static TextStyle get metricValue => _display(34, weight: FontWeight.w800, spacing: 0);
  static TextStyle get metricValueLg => _display(40, weight: FontWeight.w800, spacing: 0);

  // Body.
  static TextStyle get titleMd => _body(17, weight: FontWeight.w700);
  static TextStyle get titleSm => _body(15, weight: FontWeight.w600);
  static TextStyle get body => _body(14, color: AppColors.textSecondary);
  static TextStyle get bodyStrong => _body(14, weight: FontWeight.w600);
  static TextStyle get caption => _body(12, color: AppColors.textMuted);
  static TextStyle get captionStrong => _body(12, weight: FontWeight.w600);
  static TextStyle get chip => _body(11, weight: FontWeight.w600, height: 1.2);
}
