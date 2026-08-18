import 'package:flutter/material.dart';

import '../../app/router/app_routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Organs that currently have a full detail screen wired up. The organ menu
/// still lists the rest (as "soon").
const Set<String> kNavigableOrgans = <String>{'heart', 'lungs'};

/// Opens the organ-detail screen for [id].
///
/// [replace] swaps the current detail screen for the selected one (used when
/// the menu is opened from an already-open detail page); otherwise a new detail
/// screen is pushed. Organs without data surface a "coming soon" snackbar.
void openOrganDetail(BuildContext context, String id, {bool replace = false}) {
  if (!kNavigableOrgans.contains(id)) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.surfaceHigh,
          content: Text(
            '${id[0].toUpperCase()}${id.substring(1)} metrics coming soon',
            style: AppTypography.body,
          ),
        ),
      );
    return;
  }
  final OrganDetailArgs args = OrganDetailArgs(id);
  if (replace) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.organDetail, arguments: args);
  } else {
    Navigator.of(context).pushNamed(AppRoutes.organDetail, arguments: args);
  }
}
