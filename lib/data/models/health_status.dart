import 'package:flutter/widgets.dart';

import '../../core/theme/app_colors.dart';

/// Qualitative status shared by metrics, chips and gauges.
///
/// Keeping the mapping from status → color in one enum guarantees the whole
/// app speaks the same visual language (green = good, red = risk, …).
enum HealthStatus {
  veryLow,
  low,
  moderate,
  optimal,
  high,
  veryHigh,
  good,
  risk;

  static HealthStatus fromString(String? raw) {
    switch (raw) {
      case 'veryLow':
        return HealthStatus.veryLow;
      case 'low':
        return HealthStatus.low;
      case 'moderate':
        return HealthStatus.moderate;
      case 'optimal':
        return HealthStatus.optimal;
      case 'high':
        return HealthStatus.high;
      case 'veryHigh':
        return HealthStatus.veryHigh;
      case 'risk':
        return HealthStatus.risk;
      case 'good':
      default:
        return HealthStatus.good;
    }
  }

  Color get color {
    switch (this) {
      case HealthStatus.veryLow:
      case HealthStatus.risk:
        return AppColors.bad;
      case HealthStatus.low:
        return AppColors.warn;
      case HealthStatus.moderate:
        return AppColors.warnBright;
      case HealthStatus.optimal:
        return AppColors.goodBright;
      case HealthStatus.high:
        return AppColors.good;
      case HealthStatus.veryHigh:
        return const Color(0xFF23B24B);
      case HealthStatus.good:
        return AppColors.good;
    }
  }

  bool get isPositive =>
      this == HealthStatus.good ||
      this == HealthStatus.optimal ||
      this == HealthStatus.high ||
      this == HealthStatus.veryHigh;
}
