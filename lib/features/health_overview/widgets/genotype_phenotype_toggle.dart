import 'package:dotsin_care/core/constants/app_assets.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../cubit/health_overview_cubit.dart';

/// The segmented "Genotype / Phenotype" switch with an animated sliding
/// selection pill.
class GenotypePhenotypeToggle extends StatelessWidget {
  const GenotypePhenotypeToggle({
    super.key,
    required this.tab,
    required this.onChanged,
  });

  final OverviewTab tab;
  final ValueChanged<OverviewTab> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.7),
        borderRadius: Corners.brPill,
        border: Border.all(color: AppColors.hairline),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints c) {
          final double segW = c.maxWidth / 2;
          return Stack(
            children: <Widget>[
              AnimatedAlign(
                duration: Motion.fast,
                curve: Curves.easeOutCubic,
                alignment: tab == OverviewTab.genotype
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                child: Container(
                  width: segW,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceHigh,
                    borderRadius: Corners.brPill,
                    border: Border.all(color: AppColors.hairlineStrong),
                  ),
                ),
              ),
              Row(
                children: <Widget>[
                  _segment('Genotype', OverviewTab.genotype),
                  _segment('Phenotype', OverviewTab.phenotype),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _segment(String label, OverviewTab value) {
    final bool selected = tab == value;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(value),
        child: Center(
          child: Text(
            label,
            style: AppTypography.titleSm.copyWith(
              color: selected ? AppColors.textPrimary : AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}
