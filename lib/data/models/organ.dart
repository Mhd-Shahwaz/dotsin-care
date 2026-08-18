import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

import '../../core/constants/app_assets.dart';
import '../../core/utils/hex_color.dart';
import 'enums.dart';
import 'health_status.dart';
import 'metric_chip.dart';
import 'recommendation.dart';
import 'risk_metric.dart';

/// Parses a list of chips, forcing every chip's [status] (strengths are green,
/// weaknesses are red) so the JSON stays terse.
List<MetricChip> _chips(dynamic raw, HealthStatus status) =>
    (raw as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) => MetricChip.fromJson(e as Map<String, dynamic>, statusOverride: status))
        .toList(growable: false);

/// An annotation bubble pinned around the organ / body hero art.
class OrganCallout extends Equatable {
  const OrganCallout({
    required this.text,
    required this.tone,
    required this.side,
    required this.verticalBias,
    this.dx = 0,
    this.anchorX,
    this.anchorY,
    this.action,
  });

  final String text;
  final CalloutTone tone;

  /// Which rail the bubble anchors to: `"left"` or `"right"`.
  final CalloutSide side;

  /// Vertical placement of the info bubble: `0.0` = top of the hero,
  /// `1.0` = bottom (JSON key `bias`).
  final double verticalBias;

  /// Horizontal fine-tune of the bubble in logical pixels, measured inward from
  /// [side]'s edge (JSON key `dx`). Positive moves the bubble toward the centre.
  final double dx;

  /// The marker dot's position **on the anatomy/organ art**, as fractions of the
  /// hero box: `ax` 0→1 = left→right, `ay` 0→1 = top→bottom (JSON keys `ax`,`ay`).
  /// When both are set, a glowing dot is drawn there and a leader line connects
  /// it to the bubble. Omit to show the bubble with no on-art marker.
  final double? anchorX;
  final double? anchorY;

  /// Optional call-to-action ("View in Details →").
  final String? action;

  bool get hasAnchor => anchorX != null && anchorY != null;

  factory OrganCallout.fromJson(Map<String, dynamic> json) {
    return OrganCallout(
      text: json['text'] as String? ?? '',
      tone: CalloutTone.fromString(json['tone'] as String?),
      side: CalloutSide.fromString(json['side'] as String?),
      verticalBias: (json['bias'] as num?)?.toDouble() ?? 0.4,
      dx: (json['dx'] as num?)?.toDouble() ?? 0,
      anchorX: (json['ax'] as num?)?.toDouble(),
      anchorY: (json['ay'] as num?)?.toDouble(),
      action: json['action'] as String?,
    );
  }

  @override
  List<Object?> get props =>
      <Object?>[text, tone, side, verticalBias, dx, anchorX, anchorY, action];
}

/// A full organ dossier powering the organ-detail screen.
class Organ extends Equatable {
  const Organ({
    required this.id,
    required this.name,
    required this.accent,
    required this.overviewTitle,
    required this.gaugeTitle,
    required this.score,
    required this.callouts,
    required this.recommendation,
    required this.strengths,
    required this.weaknesses,
    required this.riskTitle,
    required this.riskMetrics,
  });

  final String id;
  final String name;
  final Color accent;
  final String overviewTitle; // "Heart Conditions Overview"
  final String gaugeTitle; // "Heart Condition"
  final int score; // 0..100 for the tick-ring gauge
  final List<OrganCallout> callouts;
  final RecommendationBlock recommendation;
  final List<MetricChip> strengths;
  final List<MetricChip> weaknesses;
  final String riskTitle;
  final List<RiskMetric> riskMetrics;

  String get iconAsset => AppAssets.iconFor(id);
  String get heroAsset => AppAssets.heroFor(id);
  bool get hasHeroImage => AppAssets.organHeroes.containsKey(id);

  factory Organ.fromJson(Map<String, dynamic> json) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) fromJson) =>
        (json[key] as List<dynamic>? ?? const <dynamic>[])
            .map((dynamic e) => fromJson(e as Map<String, dynamic>))
            .toList(growable: false);

    return Organ(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      accent: hexToColor(json['accent'] as String?),
      overviewTitle: json['overviewTitle'] as String? ?? '',
      gaugeTitle: json['gaugeTitle'] as String? ?? '',
      score: (json['score'] as num?)?.round() ?? 0,
      callouts: list('callouts', OrganCallout.fromJson),
      recommendation: RecommendationBlock.fromJson(
        json['recommendation'] as Map<String, dynamic>? ?? const <String, dynamic>{},
      ),
      strengths: _chips(json['strengths'], HealthStatus.good),
      weaknesses: _chips(json['weaknesses'], HealthStatus.risk),
      riskTitle: json['riskTitle'] as String? ?? '',
      riskMetrics: list('riskMetrics', RiskMetric.fromJson),
    );
  }

  @override
  List<Object?> get props => <Object?>[id, name, score, accent];
}
