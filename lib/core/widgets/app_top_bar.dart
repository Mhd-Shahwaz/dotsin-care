import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// The shared translucent top bar: back chevron, centered title and an optional
/// trailing action. Sits over the aura background (no solid AppBar surface).
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.onBack,
    this.trailing,
    this.showBack = true,
  });

  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Center(child: Text(title, style: AppTypography.screenTitle)),
          if (showBack)
            Align(
              alignment: Alignment.centerLeft,
              child: _CircleIconButton(
                icon: Icons.arrow_back_rounded,
                onTap: onBack ?? () => Navigator.of(context).maybePop(),
              ),
            ),
          if (trailing != null)
            Align(alignment: Alignment.centerRight, child: trailing!),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: AppColors.textPrimary, size: 24),
      splashRadius: 22,
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
    );
  }
}
