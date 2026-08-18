import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// A translucent, subtly-bordered "glass" surface used for the recommendation
/// cards, chart card, risk rows, etc. Optionally tinted by an [accent] glow.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Insets.lg),
    this.borderRadius = Corners.brLg,
    this.accent,
    this.borderColor,
    this.gradient,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final Color? accent;
  final Color? borderColor;
  final Gradient? gradient;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color border = borderColor ??
        (accent?.withValues(alpha: 0.45) ?? AppColors.hairline);

    final Widget card = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: gradient ??
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                AppColors.surface.withValues(alpha: 0.9),
                AppColors.surfaceLow.withValues(alpha: 0.9),
              ],
            ),
        border: Border.all(color: border, width: 1),
        boxShadow: accent == null
            ? null
            : <BoxShadow>[
                BoxShadow(
                  color: accent!.withValues(alpha: 0.18),
                  blurRadius: 24,
                  spreadRadius: -6,
                ),
              ],
      ),
      child: Padding(padding: padding, child: child),
    );

    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      borderRadius: borderRadius,
      child: InkWell(borderRadius: borderRadius, onTap: onTap, child: card),
    );
  }
}
