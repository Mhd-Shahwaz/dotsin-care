import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/painters/human_body_painter.dart';
import '../../../core/widgets/portal_ring.dart';

/// The procedurally-drawn holographic body standing on the glowing portal.
/// Breathes via a slow pulse animation.
class HumanBodyHero extends StatefulWidget {
  const HumanBodyHero({super.key, this.height = 340, this.accent = const Color(0xFF35D6C9)});

  final double height;
  final Color accent;

  @override
  State<HumanBodyHero> createState() => _HumanBodyHeroState();
}

class _HumanBodyHeroState extends State<HumanBodyHero> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Positioned(
            bottom: 0,
            child: PortalRing(accent: const Color(0xFFF5A623), width: 240, height: 96),
          ),
          Positioned.fill(
            bottom: 40,
            child: _BodyArt(controller: _c, accent: widget.accent),
          ),
        ],
      ),
    );
  }
}

/// Renders the anatomy image when one is bundled at [AppAssets.bodyHero];
/// otherwise falls back to the animated procedural body.
class _BodyArt extends StatelessWidget {
  const _BodyArt({required this.controller, required this.accent});

  final AnimationController controller;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.bodyHero,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      // When the asset is missing (nothing dropped in assets/images/body yet)
      // gracefully fall back to the hand-drawn body.
      errorBuilder: (BuildContext context, Object error, StackTrace? stack) {
        return AnimatedBuilder(
          animation: controller,
          builder: (BuildContext context, _) => CustomPaint(
            painter: HumanBodyPainter(pulse: controller.value, glow: accent),
            size: Size.infinite,
          ),
        );
      },
    );
  }
}
