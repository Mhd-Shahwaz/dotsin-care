import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/gauges/medication_line_chart.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../data/models/chart_series.dart';

/// The "Mediation Stats" card: series pills (Dopamine / Serotonin), title,
/// rotated y-axis label, the animated chart and a small legend.
class MedicationChartCard extends StatelessWidget {
  const MedicationChartCard({
    super.key,
    required this.chart,
    required this.activeSeries,
    required this.onSelectSeries,
  });

  final MedicationChart chart;
  final ChartSeries activeSeries;
  final ValueChanged<String> onSelectSeries;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            for (final ChartSeries s in chart.series)
              Padding(
                padding: const EdgeInsets.only(right: Insets.md),
                child: _SeriesPill(
                  label: s.label,
                  selected: s.id == activeSeries.id,
                  onTap: () => onSelectSeries(s.id),
                ),
              ),
          ],
        ),
        const SizedBox(height: Insets.md),
        GlassCard(
          padding: const EdgeInsets.fromLTRB(Insets.sm, Insets.lg, Insets.md, Insets.md),
          child: Column(
            children: <Widget>[
              Text(chart.title, style: AppTypography.captionStrong),
              const SizedBox(height: Insets.sm),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  RotatedBox(
                    quarterTurns: 3,
                    child: Text(chart.yAxisLabel, style: AppTypography.caption),
                  ),
                  Expanded(
                    child: MedicationLineChart(chart: chart, series: activeSeries),
                  ),
                ],
              ),
              const SizedBox(height: Insets.sm),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: Insets.lg,
                runSpacing: Insets.xs,
                children: <Widget>[
                  for (final ChartLegendItem l in chart.legend) _LegendDot(item: l),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SeriesPill extends StatelessWidget {
  const _SeriesPill({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Motion.fast,
        padding: const EdgeInsets.symmetric(horizontal: Insets.xl, vertical: Insets.md),
        decoration: BoxDecoration(
          borderRadius: Corners.brPill,
          gradient: selected
              ? const LinearGradient(colors: <Color>[AppColors.good, Color(0xFF17A94F)])
              : null,
          color: selected ? null : AppColors.surfaceHigh.withValues(alpha: 0.6),
          border: Border.all(
            color: selected ? Colors.transparent : AppColors.hairline,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.titleSm.copyWith(
            color: selected ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.item});
  final ChartLegendItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(width: 8, height: 8, decoration: BoxDecoration(color: item.color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(item.label, style: AppTypography.chip.copyWith(color: AppColors.textMuted)),
      ],
    );
  }
}
