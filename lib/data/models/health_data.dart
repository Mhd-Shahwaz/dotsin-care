import 'package:equatable/equatable.dart';

import 'metric_detail.dart';
import 'organ.dart';
import 'overview_data.dart';

/// Root aggregate parsed from `assets/data/health_data.json`.
class HealthData extends Equatable {
  const HealthData({
    required this.overview,
    required this.organs,
    required this.metricDetails,
  });

  final OverviewData overview;
  final List<Organ> organs;
  final Map<String, MetricDetail> metricDetails;

  Organ organById(String id) =>
      organs.firstWhere((Organ o) => o.id == id, orElse: () => organs.first);

  MetricDetail? metricById(String? id) => id == null ? null : metricDetails[id];

  factory HealthData.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> details =
        json['metricDetails'] as Map<String, dynamic>? ?? const <String, dynamic>{};

    return HealthData(
      overview: OverviewData.fromJson(
        json['overview'] as Map<String, dynamic>? ?? const <String, dynamic>{},
      ),
      organs: (json['organs'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic e) => Organ.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
      metricDetails: details.map(
        (String key, dynamic value) => MapEntry<String, MetricDetail>(
          key,
          MetricDetail.fromJson(key, value as Map<String, dynamic>),
        ),
      ),
    );
  }

  @override
  List<Object?> get props => <Object?>[overview, organs, metricDetails];
}
