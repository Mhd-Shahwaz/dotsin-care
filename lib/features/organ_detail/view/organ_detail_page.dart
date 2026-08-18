import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remix/flutter_remix.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/health_score.dart';
import '../../../core/utils/organ_selection.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../../../core/widgets/aura_background.dart';
import '../../../core/widgets/gauges/tick_ring_gauge.dart';
import '../../../core/widgets/hero_with_callouts.dart';
import '../../../core/widgets/recommendation_card.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/strengths_weaknesses.dart';
import '../../../data/models/organ.dart';
import '../../../data/models/risk_metric.dart';
import '../../../data/repositories/health_repository.dart';
import '../../health_overview/widgets/organ_metrics_menu.dart';
import '../cubit/organ_detail_cubit.dart';
import '../widgets/organ_hero.dart';
import '../widgets/risk_assessment_row.dart';

/// Detail screen for a single organ (Heart, Lungs): hero + score gauge +
/// recommendations + strengths/weakness + risk assessment list.
class OrganDetailPage extends StatelessWidget {
  const OrganDetailPage({super.key, required this.organId});

  final String organId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrganDetailCubit>(
      create: (BuildContext context) =>
          OrganDetailCubit(context.read<HealthRepository>())..load(organId),
      child: const _OrganDetailView(),
    );
  }
}

class _OrganDetailView extends StatelessWidget {
  const _OrganDetailView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<OrganDetailCubit, OrganDetailState>(
        builder: (BuildContext context, OrganDetailState state) {
          final Organ? organ = state.organ;
          final Color accent =
              organ == null ? AppColors.good : colorForScore(organ.score);
          return AuraBackground(
            accent: accent,
            child: SafeArea(
              child: Stack(
                children: <Widget>[
                  if (state.isLoading || organ == null)
                    const Center(child: CircularProgressIndicator(color: AppColors.good))
                  else
                    _content(context, organ, accent),
                  if (organ != null)
                    OrganMetricsMenu(
                      open: state.menuOpen,
                      selectedId: organ.id,
                      onClose: () => context.read<OrganDetailCubit>().setMenu(false),
                      onSelectOrgan: (String id) => _selectOrgan(context, organ, id),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Swaps the current detail screen for the picked organ (or closes the menu
  /// if the current organ is re-selected).
  void _selectOrgan(BuildContext context, Organ current, String id) {
    context.read<OrganDetailCubit>().setMenu(false);
    if (id == current.id) return;
    openOrganDetail(context, id, replace: true);
  }

  Widget _content(BuildContext context, Organ organ, Color accent) {
    return CustomScrollView(
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.section),
          sliver: SliverList(
            delegate: SliverChildListDelegate(<Widget>[
              AppTopBar(
                title: 'Phenotype',
                trailing: IconButton(
                  icon: const Icon(FlutterRemix.body_scan_line, color: AppColors.textSecondary),
                  tooltip: 'Select organ',
                  onPressed: () => context.read<OrganDetailCubit>().toggleMenu(),
                ),
              ),
              const SizedBox(height: Insets.sm),
              CenteredHeading(organ.overviewTitle, style: AppTypography.sectionTitle),
              const SizedBox(height: Insets.sm),
              HeroWithCallouts(
                height: 320,
                hero: OrganHero(organ: organ),
                callouts: organ.callouts,
              ),
              const SizedBox(height: Insets.xl),
              CenteredHeading(organ.gaugeTitle),
              const SizedBox(height: Insets.xl),
              Center(child: TickRingGauge(percent: organ.score, color: accent, size: 250)),
              const SizedBox(height: Insets.section),
              RecommendationCard(
                block: organ.recommendation,
                accent: organ.recommendation.ordered ? AppColors.bad : AppColors.info,
              ),
              const SizedBox(height: Insets.xl),
              StrengthsWeaknesses(strengths: organ.strengths, weaknesses: organ.weaknesses),
              const SizedBox(height: Insets.section),
              SectionTitle(organ.riskTitle, style: AppTypography.sectionTitle.copyWith(fontSize: 18)),
              const SizedBox(height: Insets.lg),
              for (final RiskMetric m in organ.riskMetrics) ...<Widget>[
                RiskAssessmentRow(
                  metric: m,
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.metricDetail,
                    arguments: MetricDetailArgs(m.detailId!),
                  ),
                ),
                const SizedBox(height: Insets.md),
              ],
            ]),
          ),
        ),
      ],
    );
  }
}
