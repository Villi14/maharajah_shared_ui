import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../model/app_themes.dart';
import 'edge_ornaments.dart';

/// The moves of a game written round the inside of a tube that runs away
/// from the viewer (trial, 2026-10-20, owner's idea): the score winds in a
/// spiral from the edges of the screen towards a far point, each turn
/// deeper, smaller and fainter than the one before. A still picture.
///
/// The score is Morphy's Opera Game (Paris, 1858), short and known to every
/// player. It runs clockwise, as time does on a clock face (owner,
/// 2026-10-20): "1. e4" stands at twelve o'clock at the top of the screen,
/// upright there, and the game winds on clockwise and down into the tunnel;
/// nothing comes before it. Its first six o'clock sits just above the gilt
/// border, and the spiral never reaches down into the border. Read clockwise,
/// the letters stand with their heads towards the edge of the screen, as
/// round the rim of a coin. In the gilt of the
/// bottom border, so it shows on a light theme as on a dark one. Painted
/// once and never again unless the size or the theme changes; nothing in it
/// takes space.
class NotationTunnel extends StatelessWidget {
  const NotationTunnel({super.key, required this.theme});

  final AppTheme theme;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _NotationTunnelPainter(
            insets: MediaQuery.paddingOf(context),
            color: theme.isLight
                ? const Color(0xFF8A6A3A)
                : const Color(0xFFC2A266),
            strength: theme.isLight ? 0.045 : 0.05,
          ),
        ),
      ),
    );
  }
}

class _NotationTunnelPainter extends CustomPainter {
  _NotationTunnelPainter({
    required this.insets,
    required this.color,
    required this.strength,
  });

  final EdgeInsets insets;

  final Color color;

  /// The alpha of the nearest letters; the far ones fade from it to none.
  final double strength;

  static const String _score =
      '1. e4 e5 2. Nf3 d6 3. d4 Bg4 4. dxe5 Bxf3 5. Qxf3 dxe5 '
      '6. Bc4 Nf6 7. Qb3 Qe7 8. Nc3 c6 9. Bg5 b5 10. Nxb5 cxb5 '
      '11. Bxb5+ Nbd7 12. O-O-O Rd8 13. Rxd7 Rxd7 14. Rd1 Qe6 '
      '15. Bxd7+ Nxd7 16. Qb8+ Nxb8 17. Rd8#   ';

  /// How much nearer each turn of the spiral is than the next one in: the
  /// gap between turns is the rest, and the letters fill most of it.
  static const double _perTurn = 0.80;

  /// The letters' height as a share of their distance from the far point.
  static const double _letter = 0.13;

  /// Letters are laid out once at this size and scaled to each place.
  static const double _layoutSize = 64;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    // The letters grow outwards from the spiral. Twelve o'clock, where the
    // game starts, sits under the top of the screen, and the six o'clock
    // half a turn on from it on the top of the gilt border, each with a
    // little air, so nothing reaches lower; the far point falls where
    // those two meet.
    final top = insets.top + 8;
    final bottom = size.height - EdgeOrnaments.reachFor(size, insets) - 8;
    final twelve = (bottom - top) / ((1 + _letter) * (1 + math.sqrt(_perTurn)));
    if (twelve <= 0) return;
    final far = Offset(size.width / 2, top + twelve * (1 + _letter));

    // Laid out once per letter and shade: eight steps of fade are enough
    // at these alphas, and laying out every letter on its own would be
    // thousands of layouts.
    const shades = 8;
    final glyphs = <(String, int), TextPainter>{};
    TextPainter glyph(String ch, int shade) => glyphs.putIfAbsent(
      (ch, shade),
      () => TextPainter(
        text: TextSpan(
          text: ch,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: _layoutSize,
            color: color.withValues(alpha: strength * shade / shades),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(),
    );

    // r = twelve · perTurn^(turns wound since twelve o'clock): a
    // logarithmic spiral, which is how a helix on a tube looks from inside
    // it. θ grows clockwise on the screen (y points down), and the score
    // reads in the order it winds.
    final shrink = math.log(_perTurn) / (2 * math.pi);
    const start = -math.pi / 2;
    double radius(double theta) => twelve * math.exp(shrink * (theta - start));

    // The score's [index]th letter (any integer: it repeats both ways),
    // centred on [mid].
    void letter(int index, double mid) {
      final ch = _score[index % _score.length];
      if (ch == ' ') return;
      final rm = radius(mid);
      final near = math.pow(rm / twelve, 0.6).toDouble();
      final shade = (near * shades).ceil().clamp(1, shades);
      final tp = glyph(ch, shade);
      final at = far + Offset(math.cos(mid), math.sin(mid)) * rm;
      canvas.save();
      canvas.translate(at.dx, at.dy);
      // The letter's foot on the spiral, its head towards the screen's
      // edge, its baseline along the spiral.
      canvas.rotate(mid + math.pi / 2);
      canvas.scale(rm * _letter / _layoutSize);
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height));
      canvas.restore();
    }

    // How far along the spiral a letter takes at radius [r]: its own width
    // (plus a hair), so the spacing reads like type at every depth.
    double step(int index, double r) {
      final height = r * _letter;
      final ch = _score[index % _score.length];
      final width = glyph(ch, shades).width * height / _layoutSize;
      return (width + height * 0.04) / r;
    }

    // From twelve o'clock on, clockwise and in.
    var theta = start;
    for (var index = 0; radius(theta) * _letter >= 3; index++) {
      final d = step(index, radius(theta));
      letter(index, theta + d / 2);
      theta += d;
    }

    for (final tp in glyphs.values) {
      tp.dispose();
    }
  }

  @override
  bool shouldRepaint(_NotationTunnelPainter old) =>
      old.insets != insets || old.color != color || old.strength != strength;
}
