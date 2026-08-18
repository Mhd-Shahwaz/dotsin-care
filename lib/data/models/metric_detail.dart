import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

import '../../core/utils/hex_color.dart';
import 'health_status.dart';

/// One row in the speedometer screen's "RANGES" legend.
class RangeItem extends Equatable {
  const RangeItem({required this.color, required this.value, required this.name});

  final Color color;
  final String value; // "< 4.46 mcg/dL"
  final String name; // "VERY LOW"

  factory RangeItem.fromJson(Map<String, dynamic> json) => RangeItem(
    color: hexToColor(json['color'] as String?),
    value: json['value'] as String? ?? '',
    name: json['name'] as String? ?? '',
  );

  @override
  List<Object?> get props => <Object?>[color, value, name];
}

/// An expandable "parameters impacted by…" card.
class ParameterInfo extends Equatable {
  const ParameterInfo({required this.title, required this.body});

  final String title;
  final String body;

  factory ParameterInfo.fromJson(Map<String, dynamic> json) => ParameterInfo(
    title: json['title'] as String? ?? '',
    body: json['body'] as String? ?? '',
  );

  @override
  List<Object?> get props => <Object?>[title, body];
}

/// Backing data for the metric-detail (speedometer) screen — e.g. "Mentzer".
class MetricDetail extends Equatable {
  const MetricDetail({
    required this.id,
    required this.name,
    required this.value,
    required this.unit,
    required this.statusLabel,
    required this.status,
    required this.min,
    required this.max,
    required this.ranges,
    required this.parametersTitle,
    required this.parameters,
    required this.aboutTitle,
    required this.aboutBody,
  });

  final String id;
  final String name;
  final double value;
  final String unit;
  final String statusLabel; // "optimal"
  final HealthStatus status; // drives needle badge color
  final double min;
  final double max;
  final List<RangeItem> ranges;
  final String parametersTitle;
  final List<ParameterInfo> parameters;
  final String aboutTitle;
  final String aboutBody;

  /// Normalised needle position in 0..1 across the gauge.
  double get normalized =>
      max <= min ? 0 : ((value - min) / (max - min)).clamp(0.0, 1.0);

  factory MetricDetail.fromJson(String id, Map<String, dynamic> json) {
    return MetricDetail(
      id: id,
      name: json['name'] as String? ?? '',
      value: (json['value'] as num?)?.toDouble() ?? 0,
      unit: json['unit'] as String? ?? '',
      statusLabel: json['statusLabel'] as String? ?? '',
      status: HealthStatus.fromString(json['status'] as String?),
      min: (json['min'] as num?)?.toDouble() ?? 0,
      max: (json['max'] as num?)?.toDouble() ?? 100,
      ranges: (json['ranges'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic e) => RangeItem.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
      parametersTitle: json['parametersTitle'] as String? ?? '',
      parameters: (json['parameters'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic e) => ParameterInfo.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
      aboutTitle: json['aboutTitle'] as String? ?? '',
      aboutBody: json['aboutBody'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => <Object?>[id, name, value, status];
}
