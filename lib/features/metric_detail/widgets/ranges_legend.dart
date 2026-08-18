import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/metric_detail.dart';

/// The "RANGES" two-column legend of colored thresholds.
class RangesLegend extends StatelessWidget {
  const RangesLegend({super.key, required this.ranges});

  final List<RangeItem> ranges;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: ranges.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 58,
        crossAxisSpacing: Insets.xl,
        mainAxisSpacing: Insets.md,
      ),
      itemBuilder: (BuildContext context, int i) => _RangeTile(item: ranges[i]),
    );
  }
}

class _RangeTile extends StatelessWidget {
  const _RangeTile({required this.item});
  final RangeItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: Corners.brSm,
            color: item.color,
            boxShadow: <BoxShadow>[
              BoxShadow(color: item.color.withValues(alpha: 0.6), blurRadius: 14, spreadRadius: -2),
            ],
          ),
        ),
        const SizedBox(width: Insets.md),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(item.value,
                  style: AppTypography.bodyStrong.copyWith(fontSize: 15),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              Text(item.name,
                  style: AppTypography.chip.copyWith(color: AppColors.textMuted, letterSpacing: 0.5)),
            ],
          ),
        ),
      ],
    );
  }
}
