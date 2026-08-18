import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/health_score.dart';
import '../../../core/widgets/gauges/tick_ring_gauge.dart';
import '../../../core/widgets/recommendation_card.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/strengths_weaknesses.dart';
import '../../../data/models/overview_data.dart';

/// "Immune system strength" — a tick-ring gauge, its recommendation card and
/// the strengths/weakness grids.
class ImmuneSectionView extends StatelessWidget {
  const ImmuneSectionView({super.key, required this.immune});

  final ImmuneSection immune;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        CenteredHeading(immune.title),
        const SizedBox(height: Insets.section),
        Center(
          child: TickRingGauge(
            percent: immune.score,
            color: colorForScore(immune.score),
            size: 230,
          ),
        ),
        const SizedBox(height: Insets.xxl),
        RecommendationCard(
          block: immune.recommendation,
          accent: AppColors.info,
          filled: true,
        ),
        const SizedBox(height: Insets.xl),
        StrengthsWeaknesses(
          strengths: immune.strengths,
          weaknesses: immune.weaknesses,
        ),
      ],
    );
  }
}
