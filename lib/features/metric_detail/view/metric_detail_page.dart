import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../../../core/widgets/aura_background.dart';
import '../../../core/widgets/gauges/speedometer_gauge.dart';
import '../../../core/widgets/section_title.dart';
import '../../../data/models/metric_detail.dart';
import '../../../data/repositories/health_repository.dart';
import '../cubit/metric_detail_cubit.dart';
import '../widgets/expandable_param_card.dart';
import '../widgets/ranges_legend.dart';

/// Metric-detail screen (Mentzer): value readout, speedometer, ranges legend,
/// expandable parameter cards and an "ABOUT" section.
class MetricDetailPage extends StatelessWidget {
  const MetricDetailPage({super.key, required this.metricId});

  final String metricId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MetricDetailCubit>(
      create: (BuildContext context) =>
          MetricDetailCubit(context.read<HealthRepository>())..load(metricId),
      child: const _MetricDetailView(),
    );
  }
}

class _MetricDetailView extends StatelessWidget {
  const _MetricDetailView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MetricDetailCubit, MetricDetailState>(
        builder: (BuildContext context, MetricDetailState state) {
          final MetricDetail? d = state.detail;
          final Color accent = d?.status.color ?? AppColors.warn;
          return AuraBackground(
            accent: accent,
            bottomGlow: false,
            child: SafeArea(
              child: state.isLoading || d == null
                  ? const Center(child: CircularProgressIndicator(color: AppColors.warn))
                  : _content(context, state, d),
            ),
          );
        },
      ),
    );
  }

  Widget _content(BuildContext context, MetricDetailState state, MetricDetail d) {
    final MetricDetailCubit cubit = context.read<MetricDetailCubit>();
    return CustomScrollView(
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.section),
          sliver: SliverList(
            delegate: SliverChildListDelegate(<Widget>[
              const AppTopBar(title: ''),
              Center(child: Text(d.name, style: AppTypography.sectionTitleLg.copyWith(fontSize: 30))),
              const SizedBox(height: Insets.xl),
              _valueReadout(d),
              const SizedBox(height: Insets.lg),
              SpeedometerGauge(detail: d),
              const SizedBox(height: Insets.section),
              SectionTitle('RANGES', style: AppTypography.sectionTitleLg),
              const SizedBox(height: Insets.lg),
              RangesLegend(ranges: d.ranges),
              const SizedBox(height: Insets.section),
              Text(d.parametersTitle, style: AppTypography.titleSm.copyWith(color: AppColors.textSecondary)),
              const SizedBox(height: Insets.lg),
              for (int i = 0; i < d.parameters.length; i++) ...<Widget>[
                ExpandableParamCard(
                  parameter: d.parameters[i],
                  expanded: state.expandedIndex == i,
                  onTap: () => cubit.toggleParameter(i),
                ),
                const SizedBox(height: Insets.md),
              ],
              const SizedBox(height: Insets.lg),
              Text(d.aboutTitle, style: AppTypography.sectionTitle.copyWith(fontSize: 20)),
              const SizedBox(height: Insets.md),
              Text(d.aboutBody, style: AppTypography.body.copyWith(fontSize: 15, height: 1.5)),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _valueReadout(MetricDetail d) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            RichText(
              text: TextSpan(
                children: <InlineSpan>[
                  TextSpan(text: d.value.toStringAsFixed(1), style: AppTypography.metricValueLg),
                  TextSpan(text: '  ${d.unit}', style: AppTypography.titleSm.copyWith(color: AppColors.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 2),
            Text(d.statusLabel, style: AppTypography.body.copyWith(color: AppColors.textMuted)),
          ],
        ),
      ],
    );
  }
}
