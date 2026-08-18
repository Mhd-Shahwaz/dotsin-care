import 'package:equatable/equatable.dart';

import 'chart_series.dart';
import 'health_status.dart';
import 'metric_chip.dart';
import 'organ.dart';
import 'recommendation.dart';

/// The circular DNA "score" card (Hyperprolactinemia 95%).
class DnaScore extends Equatable {
  const DnaScore({
    required this.title,
    required this.subtitle,
    required this.percent,
    required this.basis,
    required this.aboutTitle,
    required this.aboutBody,
  });

  final String title;
  final String subtitle;
  final int percent;
  final String basis;
  final String aboutTitle;
  final String aboutBody;

  factory DnaScore.fromJson(Map<String, dynamic> json) => DnaScore(
    title: json['title'] as String? ?? '',
    subtitle: json['subtitle'] as String? ?? '',
    percent: (json['percent'] as num?)?.round() ?? 0,
    basis: json['basis'] as String? ?? '',
    aboutTitle: json['aboutTitle'] as String? ?? '',
    aboutBody: json['aboutBody'] as String? ?? '',
  );

  @override
  List<Object?> get props => <Object?>[title, percent];
}

/// The immune-system ring gauge + its recommendation and chip grids.
class ImmuneSection extends Equatable {
  const ImmuneSection({
    required this.title,
    required this.score,
    required this.recommendation,
    required this.strengths,
    required this.weaknesses,
  });

  final String title;
  final int score;
  final RecommendationBlock recommendation;
  final List<MetricChip> strengths;
  final List<MetricChip> weaknesses;

  factory ImmuneSection.fromJson(Map<String, dynamic> json) => ImmuneSection(
    title: json['title'] as String? ?? '',
    score: (json['score'] as num?)?.round() ?? 0,
    recommendation: RecommendationBlock.fromJson(
      json['recommendation'] as Map<String, dynamic>? ?? const <String, dynamic>{},
    ),
    strengths: (json['strengths'] as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) =>
            MetricChip.fromJson(e as Map<String, dynamic>, statusOverride: HealthStatus.good))
        .toList(growable: false),
    weaknesses: (json['weaknesses'] as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) =>
            MetricChip.fromJson(e as Map<String, dynamic>, statusOverride: HealthStatus.risk))
        .toList(growable: false),
  );

  @override
  List<Object?> get props => <Object?>[title, score];
}

/// Everything shown on the Phenotype/Genotype landing screen.
class OverviewData extends Equatable {
  const OverviewData({
    required this.title,
    required this.conditionTitle,
    required this.bodyCallouts,
    required this.chart,
    required this.dna,
    required this.immune,
  });

  final String title; // "Phenotype"
  final String conditionTitle; // "Health Conditions Overview"
  final List<OrganCallout> bodyCallouts;
  final MedicationChart chart;
  final DnaScore dna;
  final ImmuneSection immune;

  factory OverviewData.fromJson(Map<String, dynamic> json) => OverviewData(
    title: json['title'] as String? ?? 'Phenotype',
    conditionTitle: json['conditionTitle'] as String? ?? '',
    bodyCallouts: (json['bodyCallouts'] as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) => OrganCallout.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    chart: MedicationChart.fromJson(
      json['medication'] as Map<String, dynamic>? ?? const <String, dynamic>{},
    ),
    dna: DnaScore.fromJson(json['dna'] as Map<String, dynamic>? ?? const <String, dynamic>{}),
    immune: ImmuneSection.fromJson(json['immune'] as Map<String, dynamic>? ?? const <String, dynamic>{}),
  );

  @override
  List<Object?> get props => <Object?>[title, conditionTitle, bodyCallouts];
}
