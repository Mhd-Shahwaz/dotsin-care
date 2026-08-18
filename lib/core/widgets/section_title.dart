import 'package:flutter/material.dart';

import '../theme/app_typography.dart';

/// A left-aligned section heading (e.g. "Strengths :", "RANGES").
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.style, this.padding});

  final String text;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final Widget label = Text(text, style: style ?? AppTypography.sectionTitle);
    return padding == null ? label : Padding(padding: padding!, child: label);
  }
}

/// A centered, display-style heading like "Heart Condition" / "Immune system
/// strength" that sits above the gauges.
class CenteredHeading extends StatelessWidget {
  const CenteredHeading(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: style ?? AppTypography.sectionTitleLg,
        ),
      );
}
