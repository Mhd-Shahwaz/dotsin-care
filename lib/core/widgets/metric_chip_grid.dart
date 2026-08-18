import 'package:flutter/material.dart';

import '../../data/models/metric_chip.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

/// A single value/label pill (e.g. "0.05 / HCV Antibody") tinted by status.
class MetricChipTile extends StatelessWidget {
  const MetricChipTile(this.chip, {super.key});

  final MetricChip chip;

  @override
  Widget build(BuildContext context) {
    final Color c = chip.status.color;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Insets.md,
        vertical: Insets.sm,
      ),
      decoration: BoxDecoration(
        borderRadius: Corners.brSm,
        color: c.withValues(alpha: 0.08),
        border: Border.all(color: c.withValues(alpha: 0.55)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            chip.value,
            style: AppTypography.captionStrong.copyWith(color: c),
          ),
          const SizedBox(height: 2),
          Text(
            chip.label,
            style: AppTypography.chip.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// A responsive 3-column grid of [MetricChipTile]s that keeps a tidy height and
/// never overflows on narrow screens.
class MetricChipGrid extends StatelessWidget {
  const MetricChipGrid({super.key, required this.chips, this.columns = 3});

  final List<MetricChip> chips;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: chips.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: Insets.sm,
        crossAxisSpacing: Insets.sm,
        mainAxisExtent: 52,
      ),
      itemBuilder: (BuildContext context, int i) => MetricChipTile(chips[i]),
    );
  }
}
