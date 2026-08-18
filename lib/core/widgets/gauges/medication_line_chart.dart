import 'package:flutter/material.dart';

import '../../../data/models/chart_series.dart';
import '../../painters/line_chart_painter.dart';

/// Animated "draw-on" line chart. Re-runs the draw animation whenever the
/// selected [series] changes (Dopamine ⇄ Serotonin).
class MedicationLineChart extends StatefulWidget {
  const MedicationLineChart({
    super.key,
    required this.chart,
    required this.series,
    this.height = 200,
  });

  final MedicationChart chart;
  final ChartSeries series;
  final double height;

  @override
  State<MedicationLineChart> createState() => _MedicationLineChartState();
}

class _MedicationLineChartState extends State<MedicationLineChart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..forward();

  late final Animation<double> _anim =
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

  @override
  void didUpdateWidget(covariant MedicationLineChart old) {
    super.didUpdateWidget(old);
    if (old.series.id != widget.series.id) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (BuildContext context, _) => CustomPaint(
          painter: LineChartPainter(
            series: widget.series,
            animation: _anim.value,
            yMin: widget.chart.yMin,
            yMax: widget.chart.yMax,
            xMax: widget.chart.xMax,
          ),
        ),
      ),
    );
  }
}
