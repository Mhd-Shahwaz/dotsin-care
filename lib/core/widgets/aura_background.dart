import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Full-bleed background that washes the screen in a soft radial "aura" tinted
/// by [accent] — the signature look of every screen in the app.
///
/// An optional secondary glow near the bottom mimics the horizon light seen
/// under the gauges in the Figma.
class AuraBackground extends StatelessWidget {
  const AuraBackground({
    super.key,
    required this.accent,
    required this.child,
    this.bottomGlow = true,
  });

  final Color accent;
  final Widget child;
  final bool bottomGlow;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: AppColors.aura(accent)),
      child: bottomGlow
          ? Stack(
              children: <Widget>[
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -120,
                  height: 320,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: <Color>[
                          accent.withValues(alpha: 0.20),
                          accent.withValues(alpha: 0.0),
                        ],
                      ),
                    ),
                  ),
                ),
                child,
              ],
            )
          : child,
    );
  }
}
