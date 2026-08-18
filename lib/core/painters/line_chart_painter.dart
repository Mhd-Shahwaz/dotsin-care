import 'package:flutter/material.dart';

import '../../data/models/chart_series.dart';
import '../theme/app_colors.dart';
import 'painter_utils.dart';

/// Paints the "Mediation Stats" line chart with a smooth Catmull–Rom curve,
/// a green→amber→red vertical gradient stroke, a soft area fill, grid lines and
/// axis labels. The line "draws on" via [animation] (0..1).
class LineChartPainter extends CustomPainter {
  LineChartPainter({
    required this.series,
    required this.animation,
    required this.yMin,
    required this.yMax,
    required this.xMax,
  });

  final ChartSeries series;
  final double animation;
  final double yMin;
  final double yMax;
  final double xMax;

  static const double _leftPad = 34;
  static const double _bottomPad = 26;
  static const double _topPad = 12;
  static const double _rightPad = 10;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect plot = Rect.fromLTRB(
      _leftPad,
      _topPad,
      size.width - _rightPad,
      size.height - _bottomPad,
    );

    _paintGrid(canvas, plot);
    _paintAxisLabels(canvas, plot);

    final List<Offset> pts = series.points
        .map((ChartPoint p) => Offset(
              plot.left + (p.x / xMax).clamp(0.0, 1.0) * plot.width,
              plot.bottom - ((p.y - yMin) / (yMax - yMin)).clamp(0.0, 1.0) * plot.height,
            ))
        .toList(growable: false);
    if (pts.length < 2) return;

    final Path line = catmullRomPath(pts);
    _paintAreaFill(canvas, line, plot);
    _paintAnimatedLine(canvas, line, plot);
    _paintVertexDots(canvas, pts);
  }

  void _paintGrid(Canvas canvas, Rect plot) {
    final Paint grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 1;
    const int rows = 5;
    for (int i = 0; i <= rows; i++) {
      final double y = plot.top + plot.height * i / rows;
      _dashedLine(canvas, Offset(plot.left, y), Offset(plot.right, y), grid);
    }
  }

  void _dashedLine(Canvas canvas, Offset a, Offset b, Paint paint) {
    const double dash = 4, gap = 4;
    final double total = (b - a).distance;
    final Offset dir = (b - a) / total;
    double d = 0;
    while (d < total) {
      final double end = (d + dash).clamp(0.0, total);
      canvas.drawLine(a + dir * d, a + dir * end, paint);
      d += dash + gap;
    }
  }

  void _paintAxisLabels(Canvas canvas, Rect plot) {
    const TextStyle style = TextStyle(color: AppColors.textMuted, fontSize: 9);
    const int rows = 5;
    for (int i = 0; i <= rows; i++) {
      final double value = yMax - (yMax - yMin) * i / rows;
      final double y = plot.top + plot.height * i / rows;
      paintCenteredText(canvas, value.toStringAsFixed(0), Offset(plot.left - 16, y), style);
    }
    for (int x = 0; x <= xMax; x += 20) {
      final double px = plot.left + (x / xMax) * plot.width;
      paintCenteredText(canvas, '$x', Offset(px, plot.bottom + 12), style);
    }
  }

  void _paintAreaFill(Canvas canvas, Path line, Rect plot) {
    final Path area = Path.from(line)
      ..lineTo(plot.right, plot.bottom)
      ..lineTo(plot.left, plot.bottom)
      ..close();
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(
      plot.left,
      plot.top,
      plot.left + plot.width * animation,
      plot.bottom,
    ));
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            AppColors.good.withValues(alpha: 0.28),
            AppColors.good.withValues(alpha: 0.0),
          ],
        ).createShader(plot),
    );
    canvas.restore();
  }

  void _paintAnimatedLine(Canvas canvas, Path line, Rect plot) {
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(
      plot.left,
      0,
      plot.left + plot.width * animation,
      plot.bottom + _bottomPad,
    ));
    // Glow underlay.
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..color = AppColors.good.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            AppColors.goodBright,
            AppColors.warnBright,
            AppColors.badBright,
          ],
          stops: <double>[0.0, 0.55, 1.0],
        ).createShader(plot),
    );
    canvas.restore();
  }

  void _paintVertexDots(Canvas canvas, List<Offset> pts) {
    final double cutoff = pts.first.dx + (pts.last.dx - pts.first.dx) * animation;
    for (final Offset p in pts) {
      if (p.dx > cutoff) continue;
      canvas.drawCircle(p, 3.2, Paint()..color = AppColors.background);
      canvas.drawCircle(
        p,
        3.2,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = AppColors.goodBright,
      );
    }
  }

  @override
  bool shouldRepaint(covariant LineChartPainter old) =>
      old.series != series || old.animation != animation;
}
