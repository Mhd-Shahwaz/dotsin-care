import 'package:flutter/material.dart';

import '../../data/models/organ.dart';
import 'callout_bubble.dart';

/// Lays a [hero] widget in the centre and pins [callouts] to the left/right
/// rails at their vertical bias. When a callout defines an anchor
/// ([OrganCallout.hasAnchor]) a pulsing colored marker is drawn on the art at
/// that point and a leader line links it to the bubble — the "point on the
/// knee" behaviour.
///
/// Bubbles fade + slide in on first build for a subtle micro-interaction.
class HeroWithCallouts extends StatefulWidget {
  const HeroWithCallouts({
    super.key,
    required this.height,
    required this.hero,
    required this.callouts,
    this.calloutWidth = 158,
  });

  final double height;
  final Widget hero;
  final List<OrganCallout> callouts;
  final double calloutWidth;

  @override
  State<HeroWithCallouts> createState() => _HeroWithCalloutsState();
}

class _HeroWithCalloutsState extends State<HeroWithCallouts>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final Size size = Size(constraints.maxWidth, widget.height);
          return Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Positioned.fill(child: Center(child: widget.hero)),
              // Markers + leader lines sit above the art but below the bubbles,
              // so each line tucks neatly under its bubble.
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _pulse,
                  builder: (BuildContext context, _) => CustomPaint(
                    size: size,
                    painter: _CalloutLeaderPainter(
                      callouts: widget.callouts,
                      pulse: _pulse.value,
                    ),
                  ),
                ),
              ),
              for (int i = 0; i < widget.callouts.length; i++)
                _PinnedCallout(
                  callout: widget.callouts[i],
                  height: widget.height,
                  width: widget.calloutWidth,
                  delayMs: 250 + i * 140,
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Vertical placement of a callout bubble within a hero of [height].
double calloutTop(OrganCallout callout, double height) =>
    (callout.verticalBias * height).clamp(0.0, height - 56);

/// Draws the on-art marker dots and the leader lines back to each bubble.
class _CalloutLeaderPainter extends CustomPainter {
  _CalloutLeaderPainter({required this.callouts, required this.pulse});

  final List<OrganCallout> callouts;
  final double pulse;

  @override
  void paint(Canvas canvas, Size size) {
    for (final OrganCallout callout in callouts) {
      if (!callout.hasAnchor) continue;
      final Color tone = callout.tone.color;
      final Offset anchor =
          Offset(callout.anchorX! * size.width, callout.anchorY! * size.height);
      final double railX =
          callout.isLeft ? callout.dx : size.width - callout.dx;
      final Offset connect = Offset(railX, calloutTop(callout, size.height) + 26);

      // Leader line (bubble → marker). It runs to the bubble's rail edge and
      // tucks under the bubble, so it reads as emerging from the callout.
      canvas.drawLine(
        connect,
        anchor,
        Paint()
          ..color = tone.withValues(alpha: 0.7)
          ..strokeWidth = 1.5
          ..strokeCap = StrokeCap.round,
      );

      // Marker dot with a breathing halo.
      canvas.drawCircle(
        anchor,
        7 + pulse * 3,
        Paint()
          ..color = tone.withValues(alpha: 0.35)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
      canvas.drawCircle(anchor, 6, Paint()..color = tone);
      canvas.drawCircle(anchor, 2.4, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _CalloutLeaderPainter old) =>
      old.pulse != pulse || old.callouts != callouts;
}

class _PinnedCallout extends StatelessWidget {
  const _PinnedCallout({
    required this.callout,
    required this.height,
    required this.width,
    required this.delayMs,
  });

  final OrganCallout callout;
  final double height;
  final double width;
  final int delayMs;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: calloutTop(callout, height),
      left: callout.isLeft ? callout.dx : null,
      right: callout.isLeft ? null : callout.dx,
      child: _EntryAnimation(
        delayMs: delayMs,
        fromLeft: callout.isLeft,
        child: CalloutBubble(callout: callout, maxWidth: width),
      ),
    );
  }
}

/// A tiny reusable fade+slide entry used for callouts.
class _EntryAnimation extends StatefulWidget {
  const _EntryAnimation({required this.child, required this.delayMs, required this.fromLeft});

  final Widget child;
  final int delayMs;
  final bool fromLeft;

  @override
  State<_EntryAnimation> createState() => _EntryAnimationState();
}

class _EntryAnimationState extends State<_EntryAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 420));

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(Duration(milliseconds: widget.delayMs), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Animation<double> curve = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset(widget.fromLeft ? -0.15 : 0.15, 0),
          end: Offset.zero,
        ).animate(curve),
        child: widget.child,
      ),
    );
  }
}
