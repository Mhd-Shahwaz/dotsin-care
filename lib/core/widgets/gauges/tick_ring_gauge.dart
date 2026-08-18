import 'package:flutter/material.dart';

import '../../constants/app_assets.dart';
import '../../painters/tick_ring_gauge_painter.dart';
import '../../theme/app_typography.dart';

/// Animated radial score gauge. Sweeps from 0 to [percent] once on appear and
/// shows the value in the middle.
class TickRingGauge extends StatefulWidget {
  const TickRingGauge({
    super.key,
    required this.percent,
    required this.color,
    this.size = 240,
    this.showLabels = true,
  });

  /// 0..100.
  final int percent;
  final Color color;
  final double size;
  final bool showLabels;

  @override
  State<TickRingGauge> createState() => _TickRingGaugeState();
}

class _TickRingGaugeState extends State<TickRingGauge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Motion.gaugeSweep,
  )..forward();
  late final Animation<double> _anim = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (BuildContext context, _) {
          final int shown = (widget.percent * _anim.value).round();
          return CustomPaint(
            painter: TickRingGaugePainter(
              value: widget.percent / 100,
              animation: _anim.value,
              color: widget.color,
              showLabels: widget.showLabels,
            ),
            child: Center(
              child: Text('$shown%', style: AppTypography.metricValue),
            ),
          );
        },
      ),
    );
  }
}
