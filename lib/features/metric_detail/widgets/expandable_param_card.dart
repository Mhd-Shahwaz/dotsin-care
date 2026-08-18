import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/metric_detail.dart';

/// An expandable "parameter impacted by…" card with an animated chevron and
/// body reveal.
class ExpandableParamCard extends StatelessWidget {
  const ExpandableParamCard({
    super.key,
    required this.parameter,
    required this.expanded,
    required this.onTap,
  });

  final ParameterInfo parameter;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: Corners.brMd,
        onTap: onTap,
        child: AnimatedContainer(
          duration: Motion.fast,
          curve: Curves.easeOut,
          padding: const EdgeInsets.all(Insets.md),
          decoration: BoxDecoration(
            borderRadius: Corners.brMd,
            color: AppColors.surface.withValues(alpha: 0.7),
            border: Border.all(
              color: expanded ? AppColors.warn.withValues(alpha: 0.5) : AppColors.hairline,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      borderRadius: Corners.brSm,
                      color: AppColors.warn.withValues(alpha: 0.12),
                      border: Border.all(color: AppColors.warn.withValues(alpha: 0.5)),
                    ),
                    child: const Icon(Icons.verified_outlined, color: AppColors.warn, size: 22),
                  ),
                  const SizedBox(width: Insets.md),
                  Expanded(
                    child: Text(parameter.title, style: AppTypography.titleSm.copyWith(fontSize: 16)),
                  ),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: Motion.fast,
                    child: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textSecondary),
                  ),
                ],
              ),
              AnimatedCrossFade(
                firstChild: const SizedBox(width: double.infinity),
                secondChild: Padding(
                  padding: const EdgeInsets.only(top: Insets.md),
                  child: Text(parameter.body, style: AppTypography.body.copyWith(fontSize: 13)),
                ),
                crossFadeState:
                    expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: Motion.fast,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
