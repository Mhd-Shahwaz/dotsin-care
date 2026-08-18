import 'package:flutter/painting.dart';

import '../theme/app_colors.dart';

/// Maps a 0..100 health score to the gauge/aura color used everywhere:
/// green (healthy) → gold (moderate) → red (poor). Keeping this in one place
/// means the ring gauge, the background aura and any status text always agree.
Color colorForScore(int score) {
  if (score >= 70) return AppColors.good;
  if (score >= 45) return AppColors.warnBright;
  return AppColors.bad;
}
