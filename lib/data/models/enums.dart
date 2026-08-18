import 'package:flutter/widgets.dart';

import '../../core/theme/app_colors.dart';

/// Emotional tone of an annotation callout pinned to the body/organ art.
enum CalloutTone {
  good,
  bad,
  info;

  static CalloutTone fromString(String? raw) => switch (raw) {
    'bad' => CalloutTone.bad,
    'info' => CalloutTone.info,
    _ => CalloutTone.good,
  };

  Color get color => switch (this) {
    CalloutTone.good => AppColors.good,
    CalloutTone.bad => AppColors.bad,
    CalloutTone.info => AppColors.info,
  };
}

/// Which side of the hero art a callout anchors to.
enum CalloutSide {
  left,
  right;

  static CalloutSide fromString(String? raw) =>
      raw == 'right' ? CalloutSide.right : CalloutSide.left;
}
