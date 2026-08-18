import 'package:flutter/material.dart';

import '../../data/models/enums.dart';
import '../../data/models/organ.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

/// A small annotation bubble pinned around the organ/body art, its border and
/// action colored by [OrganCallout.tone].
class CalloutBubble extends StatelessWidget {
  const CalloutBubble({super.key, required this.callout, this.maxWidth = 160});

  final OrganCallout callout;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final Color tone = callout.tone.color;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: Insets.md, vertical: Insets.sm),
        decoration: BoxDecoration(
          borderRadius: Corners.brSm,
          color: AppColors.surfaceLow.withValues(alpha: 0.82),
          border: Border.all(color: tone.withValues(alpha: 0.8)),
          boxShadow: <BoxShadow>[
            BoxShadow(color: tone.withValues(alpha: 0.22), blurRadius: 16, spreadRadius: -4),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              callout.text,
              style: AppTypography.chip.copyWith(color: AppColors.textPrimary, height: 1.25),
            ),
            if (callout.action != null) ...<Widget>[
              const SizedBox(height: 4),
              Text(
                callout.action!,
                style: AppTypography.chip.copyWith(color: tone, fontWeight: FontWeight.w700),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Convenience: does a callout sit on the left or right rail?
extension CalloutSideX on OrganCallout {
  bool get isLeft => side == CalloutSide.left;
}
