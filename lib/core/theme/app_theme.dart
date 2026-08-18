import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Global [ThemeData] for the app — a dark medical dashboard.
abstract final class AppTheme {
  static ThemeData get dark {
    final ColorScheme scheme = const ColorScheme.dark(
      surface: AppColors.surface,
      primary: AppColors.good,
      secondary: AppColors.info,
      error: AppColors.bad,
    ).copyWith(surface: AppColors.background);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: scheme,
      splashFactory: InkRipple.splashFactory,
      textTheme: TextTheme(
        titleLarge: AppTypography.screenTitle,
        titleMedium: AppTypography.titleMd,
        bodyMedium: AppTypography.body,
        bodySmall: AppTypography.caption,
      ),
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      dividerColor: AppColors.hairline,
    );
  }
}

/// Reusable spacing scale (4-pt grid).
abstract final class Insets {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 28;
  static const double section = 36;

  static const EdgeInsets screenH = EdgeInsets.symmetric(horizontal: lg);
}

/// Common corner radii.
abstract final class Corners {
  static const Radius sm = Radius.circular(10);
  static const Radius md = Radius.circular(16);
  static const Radius lg = Radius.circular(22);
  static const Radius pill = Radius.circular(999);

  static const BorderRadius brSm = BorderRadius.all(sm);
  static const BorderRadius brMd = BorderRadius.all(md);
  static const BorderRadius brLg = BorderRadius.all(lg);
  static const BorderRadius brPill = BorderRadius.all(pill);
}
