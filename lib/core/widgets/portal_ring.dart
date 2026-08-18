import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../painters/portal_ring_painter.dart';

/// Continuously (slowly) rotating holographic portal disc.
class PortalRing extends StatefulWidget {
  const PortalRing({
    super.key,
    required this.accent,
    this.width = 220,
    this.height = 90,
  });

  final Color accent;
  final double width;
  final double height;

  @override
  State<PortalRing> createState() => _PortalRingState();
}

class _PortalRingState extends State<PortalRing> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: Motion.portalSpin)..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (BuildContext context, _) => CustomPaint(
          painter: PortalRingPainter(
            rotation: _controller.value * 6.2831853,
            accent: widget.accent,
          ),
        ),
      ),
    );
  }
}
