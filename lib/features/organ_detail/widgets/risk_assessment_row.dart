import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/risk_metric.dart';

/// A single row in the "Chronic … Disease Risk Assessment" list.
class RiskAssessmentRow extends StatelessWidget {
  const RiskAssessmentRow({super.key, required this.metric, this.onTap});

  final RiskMetric metric;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color c = metric.status.color;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: Corners.brMd,
        onTap: metric.hasDetail ? onTap : null,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: Insets.md, vertical: Insets.md),
          decoration: BoxDecoration(
            borderRadius: Corners.brMd,
            gradient: LinearGradient(
              colors: <Color>[
                c.withValues(alpha: 0.12),
                AppColors.surfaceLow.withValues(alpha: 0.6),
              ],
            ),
            border: Border.all(color: c.withValues(alpha: 0.45)),
          ),
          child: Row(
            children: <Widget>[
              _Badge(color: c),
              const SizedBox(width: Insets.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(metric.name, style: AppTypography.titleSm.copyWith(fontSize: 16)),
                    const SizedBox(height: 2),
                    Text(metric.subtitle, style: AppTypography.caption),
                  ],
                ),
              ),
              const SizedBox(width: Insets.sm),
              Text(
                metric.value,
                style: AppTypography.metricValue.copyWith(color: c),
              ),
              if (metric.hasDetail) ...<Widget>[
                const SizedBox(width: Insets.xs),
                Icon(Icons.chevron_right_rounded, color: c.withValues(alpha: 0.8), size: 20),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.12),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Icon(Icons.verified_outlined, color: color, size: 20),
    );
  }
}
