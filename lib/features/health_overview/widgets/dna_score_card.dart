import 'package:flutter/material.dart';

import '../../../core/painters/dna_helix_painter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/overview_data.dart';

/// The genomic "Hyperprolactinemia Score" block: an animated DNA helix mini
/// card on the left and the "ABOUT …" copy on the right.
class DnaScoreCard extends StatefulWidget {
  const DnaScoreCard({super.key, required this.dna});

  final DnaScore dna;

  @override
  State<DnaScoreCard> createState() => _DnaScoreCardState();
}

class _DnaScoreCardState extends State<DnaScoreCard> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final DnaScore d = widget.dna;
    // No IntrinsicHeight: it mis-estimates wrapped-text height and overflowed
    // the "About" column on some Android widths. Letting each column take its
    // natural height keeps the row safe at any text scale.
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(width: 150, child: _miniCard(d)),
        const SizedBox(width: Insets.lg),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(d.aboutTitle, style: AppTypography.titleMd),
              const SizedBox(height: Insets.sm),
              Text(d.aboutBody, style: AppTypography.body.copyWith(fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _miniCard(DnaScore d) {
    return Container(
      padding: const EdgeInsets.all(Insets.md),
      decoration: BoxDecoration(
        borderRadius: Corners.brMd,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[Color(0xFF0E1B33), Color(0xFF0A1020)],
        ),
        border: Border.all(color: AppColors.info.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(d.title, style: AppTypography.chip.copyWith(color: AppColors.textPrimary)),
          Text(d.subtitle, style: AppTypography.chip.copyWith(color: AppColors.textMuted, fontSize: 9)),
          const SizedBox(height: Insets.sm),
          SizedBox(
            height: 42,
            child: AnimatedBuilder(
              animation: _c,
              builder: (BuildContext context, _) =>
                  CustomPaint(painter: DnaHelixPainter(phase: _c.value * 6.2831853), size: Size.infinite),
            ),
          ),
          const SizedBox(height: Insets.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text('0%', style: AppTypography.chip.copyWith(color: AppColors.textFaint, fontSize: 9)),
              Expanded(
                child: Center(
                  child: Text('${d.percent}%', style: AppTypography.metricValue.copyWith(fontSize: 26)),
                ),
              ),
              Text('100%', style: AppTypography.chip.copyWith(color: AppColors.textFaint, fontSize: 9)),
            ],
          ),
          Center(
            child: Text(d.basis, style: AppTypography.chip.copyWith(color: AppColors.textMuted, fontSize: 9)),
          ),
        ],
      ),
    );
  }
}
