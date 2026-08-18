import 'package:flutter/material.dart';

import '../../../core/widgets/portal_ring.dart';
import '../../../data/models/organ.dart';

/// The organ's 3D art gently floating above its glowing portal.
class OrganHero extends StatefulWidget {
  const OrganHero({super.key, required this.organ, this.height = 300});

  final Organ organ;
  final double height;

  @override
  State<OrganHero> createState() => _OrganHeroState();
}

class _OrganHeroState extends State<OrganHero> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Organ organ = widget.organ;
    final double imgSize = widget.height * 0.62;
    return SizedBox(
      height: widget.height,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Positioned(
            bottom: 8,
            child: PortalRing(accent: organ.accent, width: 240, height: 96),
          ),
          Positioned.fill(
            bottom: 44,
            child: AnimatedBuilder(
              animation: _c,
              builder: (BuildContext context, Widget? child) => Transform.translate(
                offset: Offset(0, -6 + _c.value * 12),
                child: child,
              ),
              child: Center(
                child: _OrganImage(organ: organ, size: imgSize),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrganImage extends StatelessWidget {
  const _OrganImage({required this.organ, required this.size});

  final Organ organ;
  final double size;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        boxShadow: <BoxShadow>[
          BoxShadow(color: organ.accent.withValues(alpha: 0.35), blurRadius: 40, spreadRadius: -8),
        ],
      ),
      child: Image.asset(
        organ.heroAsset,
        width: size,
        height: size,
        filterQuality: FilterQuality.medium,
        fit: BoxFit.contain,
      ),
    );
  }
}
