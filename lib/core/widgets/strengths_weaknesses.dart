import 'package:flutter/material.dart';

import '../../data/models/metric_chip.dart';
import '../theme/app_theme.dart';
import 'metric_chip_grid.dart';
import 'section_title.dart';

/// The paired "Strengths :" and "Weakness :" chip grids, reused on the organ
/// detail and immune sections.
class StrengthsWeaknesses extends StatelessWidget {
  const StrengthsWeaknesses({
    super.key,
    required this.strengths,
    required this.weaknesses,
    this.strengthsLabel = 'Strengths :',
    this.weaknessLabel = 'Weakness :',
  });

  final List<MetricChip> strengths;
  final List<MetricChip> weaknesses;
  final String strengthsLabel;
  final String weaknessLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (strengths.isNotEmpty) ...<Widget>[
          SectionTitle(strengthsLabel),
          const SizedBox(height: Insets.md),
          MetricChipGrid(chips: strengths),
          const SizedBox(height: Insets.xl),
        ],
        if (weaknesses.isNotEmpty) ...<Widget>[
          SectionTitle(weaknessLabel),
          const SizedBox(height: Insets.md),
          MetricChipGrid(chips: weaknesses),
        ],
      ],
    );
  }
}
