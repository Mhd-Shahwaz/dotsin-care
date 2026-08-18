import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remix/flutter_remix.dart';

import '../../../core/utils/organ_selection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../../../core/widgets/aura_background.dart';
import '../../../core/widgets/section_title.dart';
import '../../../data/models/overview_data.dart';
import '../../../data/repositories/health_repository.dart';
import '../cubit/health_overview_cubit.dart';
import '../widgets/dna_score_card.dart';
import '../widgets/genotype_phenotype_toggle.dart';
import '../widgets/human_body_hero.dart';
import '../widgets/immune_section.dart';
import '../widgets/medication_chart_card.dart';
import '../widgets/organ_metrics_menu.dart';
import '../../../core/widgets/hero_with_callouts.dart';

/// The Phenotype/Genotype landing screen — the "one place" the user opens to
/// understand their health at a glance.
class HealthOverviewPage extends StatelessWidget {
  const HealthOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HealthOverviewCubit>(
      create: (BuildContext context) =>
          HealthOverviewCubit(context.read<HealthRepository>())..load(),
      child: const _HealthOverviewView(),
    );
  }
}

class _HealthOverviewView extends StatelessWidget {
  const _HealthOverviewView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HealthOverviewCubit, HealthOverviewState>(
        builder: (BuildContext context, HealthOverviewState state) {
          const Color accent = Color(0xFF1FA85B); // green phenotype aura
          return AuraBackground(
            accent: accent,
            child: SafeArea(
              child: Stack(
                children: <Widget>[
                  if (state.isLoading)
                    const Center(
                      child: CircularProgressIndicator(color: AppColors.good),
                    )
                  else if (state.data == null)
                    Center(
                      child: Text(
                        'Failed to load health data',
                        style: AppTypography.body,
                      ),
                    )
                  else
                    _content(context, state, state.data!.overview),
                  // Dropdown overlay lives above the scroll content.
                  OrganMetricsMenu(
                    open: state.organMenuOpen,
                    selectedId: 'heart',
                    onClose: () =>
                        context.read<HealthOverviewCubit>().setOrganMenu(false),
                    onSelectOrgan: (String id) => _openOrgan(context, id),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openOrgan(BuildContext context, String id) {
    context.read<HealthOverviewCubit>().setOrganMenu(false);
    openOrganDetail(context, id);
  }

  Widget _content(
    BuildContext context,
    HealthOverviewState state,
    OverviewData overview,
  ) {
    final HealthOverviewCubit cubit = context.read<HealthOverviewCubit>();

    return CustomScrollView(
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            Insets.lg,
            0,
            Insets.lg,
            Insets.section,
          ),
          sliver: SliverList(
            delegate: SliverChildListDelegate(<Widget>[
              AppTopBar(
                title: overview.title,
                showBack: false,
                trailing: IconButton(
                  icon: const Icon(
                    FlutterRemix.body_scan_line,
                    color: AppColors.textPrimary,
                  ),
                  tooltip: 'Select organ',
                  onPressed: cubit.toggleOrganMenu,
                ),
              ),
              const SizedBox(height: Insets.md),
              GenotypePhenotypeToggle(
                tab: state.tab,
                onChanged: cubit.selectTab,
              ),
              const SizedBox(height: Insets.xl),
              CenteredHeading(overview.conditionTitle),
              const SizedBox(height: Insets.md),
              HeroWithCallouts(
                height: 360,
                hero: const HumanBodyHero(),
                callouts: overview.bodyCallouts,
              ),
              const SizedBox(height: Insets.section),
              MedicationChartCard(
                chart: overview.chart,
                activeSeries: state.activeSeries!,
                onSelectSeries: cubit.selectSeries,
              ),
              const SizedBox(height: Insets.section),
              DnaScoreCard(dna: overview.dna),
              const SizedBox(height: Insets.section),
              ImmuneSectionView(immune: overview.immune),
            ]),
          ),
        ),
      ],
    );
  }
}
