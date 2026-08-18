import 'package:equatable/equatable.dart';

import 'health_status.dart';

/// A small value/label pill used in the "Strengths" and "Weakness" grids.
class MetricChip extends Equatable {
  const MetricChip({
    required this.value,
    required this.label,
    required this.status,
  });

  final String value;
  final String label;
  final HealthStatus status;

  factory MetricChip.fromJson(Map<String, dynamic> json, {HealthStatus? statusOverride}) {
    return MetricChip(
      value: json['value'] as String? ?? '',
      label: json['label'] as String? ?? '',
      status: statusOverride ?? HealthStatus.fromString(json['status'] as String?),
    );
  }

  @override
  List<Object?> get props => <Object?>[value, label, status];
}
