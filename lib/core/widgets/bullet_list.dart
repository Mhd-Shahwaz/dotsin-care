import 'package:flutter/material.dart';

import '../../data/models/recommendation.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

/// Renders a [RecommendationBlock]'s bullets as either a numbered or dotted
/// list, matching the heart (numbered) and lungs/immune (dotted) designs.
class BulletList extends StatelessWidget {
  const BulletList({
    super.key,
    required this.bullets,
    this.ordered = false,
    this.textStyle,
    this.markerColor = AppColors.textSecondary,
    this.spacing = Insets.sm,
  });

  final List<String> bullets;
  final bool ordered;
  final TextStyle? textStyle;
  final Color markerColor;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final TextStyle style = textStyle ?? AppTypography.body;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int i = 0; i < bullets.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == bullets.length - 1 ? 0 : spacing),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  width: ordered ? 22 : 16,
                  child: ordered
                      ? Text('${i + 1}.',
                          style: style.copyWith(color: markerColor, fontWeight: FontWeight.w700))
                      : Padding(
                          padding: const EdgeInsets.only(top: 7),
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(color: markerColor, shape: BoxShape.circle),
                          ),
                        ),
                ),
                Expanded(child: Text(bullets[i], style: style)),
              ],
            ),
          ),
      ],
    );
  }
}
