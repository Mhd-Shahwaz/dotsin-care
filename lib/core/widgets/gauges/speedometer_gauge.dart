import 'package:flutter/material.dart';

import '../../../data/models/metric_detail.dart';
import '../../painters/speedometer_painter.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_typography.dart';

/// Animated half-circle risk meter with the "MODERATE 36.7" badge beneath.
class SpeedometerGauge extends StatefulWidget {
  const SpeedometerGauge({super.key, required this.detail});

  final MetricDetail detail;

  @override
  State<SpeedometerGauge> createState() => _SpeedometerGaugeState();
}

class _SpeedometerGaugeState extends State<SpeedometerGauge> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..forward();
  late final Animation<double> _anim =
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  // A settle curve without excessive overshoot for the needle.
  late final Animation<double> _needle =
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final MetricDetail d = widget.detail;
    return Column(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.7,
          child: AnimatedBuilder(
            animation: _needle,
            builder: (BuildContext context, _) => CustomPaint(
              painter: SpeedometerPainter(
                value: d.normalized,
                animation: _needle.value.clamp(0.0, 1.0),
                segments: d.ranges.isEmpty
                    ? const <Color>[]
                    : AppColors.ramp,
              ),
            ),
          ),
        ),
        const SizedBox(height: Insets.md),
        ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1).animate(_anim),
          child: _StatusBadge(label: d.statusLabel, value: d.value, color: d.status.color),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.value, required this.color});

  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Insets.lg, vertical: Insets.sm),
      decoration: BoxDecoration(
        borderRadius: Corners.brSm,
        border: Border.all(color: color, width: 1.4),
        color: color.withValues(alpha: 0.08),
      ),
      child: RichText(
        text: TextSpan(
          style: AppTypography.titleSm.copyWith(color: color),
          children: <InlineSpan>[
            TextSpan(text: '${_capitalize(label)} '),
            TextSpan(
              text: value.toStringAsFixed(1),
              style: AppTypography.titleSm.copyWith(color: color, fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}
