import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Satu "cahaya" blur berwarna di background (radial gradient).
class GlowSpot {
  final Alignment alignment;
  final Color color;
  final double size; // relatif terhadap lebar layar

  const GlowSpot(this.alignment, this.color, {this.size = 1.5});
}

/// Background gelap dengan cahaya gradien + (opsional) tombol kembali.
class GlowBackground extends StatelessWidget {
  final List<GlowSpot> spots;
  final Widget child;
  final bool showBack;

  const GlowBackground({
    super.key,
    required this.spots,
    required this.child,
    this.showBack = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Scaffold(
      backgroundColor: kBackground,
      body: LayoutBuilder(
        builder: (context, c) {
          final glowBase = math.min(c.maxWidth, kMaxContentWidth * 1.5);
          return Stack(
            children: [
              for (final g in spots)
                // Pusat lingkaran tepat di titik `alignment` pada layar.
                Positioned.fromRect(
                  rect: Rect.fromCircle(
                    center: g.alignment.alongSize(c.biggest),
                    radius: glowBase * g.size / 2,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          g.color.withValues(alpha: 0.8),
                          g.color.withValues(alpha: 0.0),
                        ],
                      ),
                    ),
                  ),
                ),
              SafeArea(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: kMaxContentWidth,
                    ),
                    child: child,
                  ),
                ),
              ),
              if (showBack)
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(8 * s),
                    child: IconButton(
                      tooltip: 'Kembali',
                      onPressed: () => Navigator.of(context).maybePop(),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.08),
                      ),
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 22 * s,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
