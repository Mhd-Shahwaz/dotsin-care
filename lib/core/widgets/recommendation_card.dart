import 'package:flutter/material.dart';

import '../../data/models/recommendation.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import 'bullet_list.dart';
import 'glass_card.dart';

/// The titled recommendation panel used across the app.
///
/// [filled] switches between the saturated gradient look (immune / heart-attack
/// blocks) and the dark glass look (heart / lungs health blocks).
class RecommendationCard extends StatelessWidget {
  const RecommendationCard({
    super.key,
    required this.block,
    required this.accent,
    this.filled = false,
  });

  final RecommendationBlock block;
  final Color accent;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final Gradient gradient = filled
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              Color.lerp(AppColors.surface, accent, 0.30)!.withValues(alpha: 0.55),
              Color.lerp(AppColors.surfaceLow, accent, 0.10)!.withValues(alpha: 0.40),
            ],
          )
        : LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              Color.lerp(AppColors.surface, accent, 0.10)!,
              AppColors.surfaceLow.withValues(alpha: 0.95),
            ],
          );

    return GlassCard(
      accent: accent,
      gradient: gradient,
      borderColor: accent.withValues(alpha: 0.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            block.title,
            style: AppTypography.titleMd.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: Insets.md),
          BulletList(
            bullets: block.bullets,
            ordered: block.ordered,
            markerColor: filled ? AppColors.textPrimary : accent,
            textStyle: AppTypography.body.copyWith(
              color: filled ? AppColors.textPrimary.withValues(alpha: 0.92) : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
