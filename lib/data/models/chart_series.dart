import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

import '../../core/utils/hex_color.dart';

/// A single (x, y) sample for the medication line chart.
class ChartPoint extends Equatable {
  const ChartPoint(this.x, this.y);

  final double x;
  final double y;

  factory ChartPoint.fromJson(Map<String, dynamic> json) =>
      ChartPoint((json['x'] as num).toDouble(), (json['y'] as num).toDouble());

  @override
  List<Object?> get props => <Object?>[x, y];
}

/// A named legend swatch shown on the chart.
class ChartLegendItem extends Equatable {
  const ChartLegendItem({required this.label, required this.color});

  final String label;
  final Color color;

  factory ChartLegendItem.fromJson(Map<String, dynamic> json) => ChartLegendItem(
    label: json['label'] as String? ?? '',
    color: hexToColor(json['color'] as String?),
  );

  @override
  List<Object?> get props => <Object?>[label, color];
}

/// A selectable data series ("Dopamine" / "Serotonin").
class ChartSeries extends Equatable {
  const ChartSeries({required this.id, required this.label, required this.points});

  final String id;
  final String label;
  final List<ChartPoint> points;

  factory ChartSeries.fromJson(Map<String, dynamic> json) => ChartSeries(
    id: json['id'] as String? ?? '',
    label: json['label'] as String? ?? '',
    points: (json['points'] as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) => ChartPoint.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
  );

  @override
  List<Object?> get props => <Object?>[id, label, points];
}

/// The whole "Mediation Stats" chart card.
class MedicationChart extends Equatable {
  const MedicationChart({
    required this.title,
    required this.yAxisLabel,
    required this.series,
    required this.legend,
    required this.yMin,
    required this.yMax,
    required this.xMax,
  });

  final String title;
  final String yAxisLabel;
  final List<ChartSeries> series;
  final List<ChartLegendItem> legend;
  final double yMin;
  final double yMax;
  final double xMax;

  factory MedicationChart.fromJson(Map<String, dynamic> json) => MedicationChart(
    title: json['title'] as String? ?? '',
    yAxisLabel: json['yAxisLabel'] as String? ?? '',
    yMin: (json['yMin'] as num?)?.toDouble() ?? 50,
    yMax: (json['yMax'] as num?)?.toDouble() ?? 100,
    xMax: (json['xMax'] as num?)?.toDouble() ?? 120,
    series: (json['series'] as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) => ChartSeries.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    legend: (json['legend'] as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) => ChartLegendItem.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
  );

  @override
  List<Object?> get props => <Object?>[title, series, legend];
}
