import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../model/app_colors.dart';
import '../../../model/app_themes.dart';
import 'background_pattern.dart';
import 'edge_ornaments.dart';
import 'notation_tunnel.dart';

/// The glow orbs that sit on top of the theme gradient on every full screen,
/// the [NotationTunnel] behind them, and, where [ornaments] is on, the gilt
/// [EdgeOrnaments] border along its bottom.
///
/// The orbs are sized from the surface they are painted on rather than from
/// fixed pixel values: at a fixed 260 logical pixels they were a smear on a
/// phone and three small dots in the corners of a desktop window. Each one is
/// also pushed a third of its width past the edge, so what the screen shows is
/// the bright inner part of the falloff and never a circle with a visible rim.
class BackgroundGlows extends StatelessWidget {
  final AppTheme theme;

  /// The gilt bottom border, chosen screen by screen by the owner
  /// (2026-10-27): main menu, Support, LAN and the online lobby always; Play,
  /// About and Your mistakes (2026-10-28) from tablet width; saved games and
  /// army presets only while their list is empty; nowhere else.
  final bool ornaments;

  const BackgroundGlows({
    super.key,
    required this.theme,
    this.ornaments = false,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          // The short side drives the sizes, so a wide desktop window does not
          // grow the orbs until they wash the whole screen out. The clamps keep
          // both extremes sane on a small phone and on a 4K monitor.
          final short = math.min(
            constraints.maxWidth.isFinite ? constraints.maxWidth : 400.0,
            constraints.maxHeight.isFinite ? constraints.maxHeight : 800.0,
          );
          final primary = (short * 0.95).clamp(260.0, 620.0);
          final secondary = (short * 0.66).clamp(190.0, 430.0);
          final tertiary = (short * 0.82).clamp(230.0, 540.0);
          return Stack(
            children: [
              Positioned.fill(child: BackgroundPattern(theme: theme)),
              // On every screen (owner, 2026-10-27).
              Positioned.fill(child: NotationTunnel(theme: theme)),
              Positioned(
                top: -primary * 0.34,
                right: -primary * 0.28,
                child: _GlowOrb(
                  size: primary,
                  color: theme.glow.withValues(alpha: 0.26),
                ),
              ),
              Positioned(
                left: -secondary * 0.32,
                top: constraints.maxHeight.isFinite
                    ? constraints.maxHeight * 0.28
                    : 190,
                child: _GlowOrb(
                  size: secondary,
                  color: theme.glow.withValues(alpha: 0.19),
                ),
              ),
              Positioned(
                right: -tertiary * 0.3,
                bottom: -tertiary * 0.3,
                child: _GlowOrb(
                  size: tertiary,
                  color: theme.glow.withValues(alpha: 0.17),
                ),
              ),
              if (ornaments)
                Positioned.fill(child: EdgeOrnaments(theme: theme)),
            ],
          );
        },
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // A two colour radial falls off linearly and bands visibly once the orb
        // is this large; the extra stop bends it into a soft shoulder.
        gradient: RadialGradient(
          stops: const [0.0, 0.55, 1.0],
          colors: [
            color,
            color.withValues(alpha: color.a * 0.34),
            AppColors.transparent,
          ],
        ),
      ),
    );
  }
}
