import 'package:equatable/equatable.dart';

import 'health_status.dart';

/// A row in the "Chronic … Disease Risk Assessment" list.
///
/// [detailId] optionally links to a [MetricDetail] so tapping the row opens the
/// speedometer detail screen.
class RiskMetric extends Equatable {
  const RiskMetric({
    required this.name,
    required this.subtitle,
    required this.value,
    required this.status,
    this.detailId,
  });

  final String name;
  final String subtitle; // e.g. "12.3 - 15.5 secs" or "< 0.389"
  final String value; // e.g. "16.7"
  final HealthStatus status;
  final String? detailId;

  bool get hasDetail => detailId != null;

  factory RiskMetric.fromJson(Map<String, dynamic> json) {
    return RiskMetric(
      name: json['name'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      value: json['value'] as String? ?? '',
      status: HealthStatus.fromString(json['status'] as String?),
      detailId: json['detail'] as String?,
    );
  }

  @override
  List<Object?> get props => <Object?>[name, subtitle, value, status, detailId];
}
