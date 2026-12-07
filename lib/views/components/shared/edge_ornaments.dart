import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../model/app_themes.dart';
import '../../../shared_assets.dart';

/// A gilt border along the bottom of the screen wash (owner's picture,
/// 2026-10-20): king, knight and rook on scrolls in each bottom corner, a
/// crown between two scrolls at the middle, and a gold line with a diamond
/// at each end joining them. Only along the bottom: the owner tried the
/// sides and the top corners and dropped both.
///
/// Cut from the one picture into four pieces under this package's assets/textures/: the two
/// corners and the centre keep their proportions, and the line between them
/// is a short slice of the picture's own line, stretched to fill the gap, so
/// the border fits any width. Painted under everything, like the glows, so
/// nothing moves. A phone gets it smaller and fainter.
class EdgeOrnaments extends StatelessWidget {
  const EdgeOrnaments({super.key, required this.theme});

  final AppTheme theme;

  /// From this width the border is drawn larger and stronger.
  static const double wideMinWidth = 600;

  static const String leftAsset =
      '${sharedAssetPrefix}assets/textures/border_left.png';
  static const String centreAsset =
      '${sharedAssetPrefix}assets/textures/border_centre.png';
  static const String rightAsset =
      '${sharedAssetPrefix}assets/textures/border_right.png';
  static const String lineAsset =
      '${sharedAssetPrefix}assets/textures/border_line.png';

  /// The pieces' sizes in the picture, in its pixels; all are as tall.
  static const double _artHeight = 230;
  static const double _leftWidth = 429;
  static const double _centreWidth = 365;
  static const double _rightWidth = 430;

  /// The shortest stretch of line kept between a corner and the centre.
  static const double _minLine = 40;

  /// How tall the border is drawn on a screen of [size]: a share of its
  /// short side, and never so tall that the corners and the centre would
  /// not fit side by side with some line between them.
  static double heightFor(Size size) {
    final short = math.min(size.width, size.height);
    final wanted = size.width >= wideMinWidth
        ? (short * 0.12).clamp(80.0, 120.0)
        : (short * 0.15).clamp(48.0, 60.0);
    final room = size.width - 2 * marginFor(size);
    final fits =
        room *
        _artHeight /
        (_leftWidth + _centreWidth + _rightWidth + 2 * _minLine);
    return math.min(wanted, fits);
  }

  /// The gap between the border and the screen's edges.
  static double marginFor(Size size) => size.width >= wideMinWidth ? 12 : 6;

  /// How far up from the bottom of a screen of [size] the border reaches,
  /// [insets] included: what a drawing on the wash keeps clear of.
  static double reachFor(Size size, EdgeInsets insets) =>
      heightFor(size) + marginFor(size) + insets.bottom;

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.paddingOf(context);
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : 400.0;
          final height = constraints.maxHeight.isFinite
              ? constraints.maxHeight
              : 800.0;
          final size = Size(width, height);
          final wide = width >= wideMinWidth;
          final h = heightFor(size);
          final k = h / _artHeight;
          final margin = marginFor(size);
          final left = margin + insets.left;
          final right = width - margin - insets.right;
          final bottom = margin + insets.bottom;
          final leftEnd = left + _leftWidth * k;
          final rightStart = right - _rightWidth * k;
          final centreStart = width / 2 - _centreWidth * k / 2;
          final centreEnd = centreStart + _centreWidth * k;
          // The picture is bronze and gold on dark pieces: full strength on
          // a dark wash, a touch lighter on a light one, fainter on a phone.
          // One layer for the whole border, so where a line slice tucks
          // under a piece the two do not add up to a brighter seam.
          final opacity = (theme.isLight ? 0.82 : 0.90) * (wide ? 1.0 : 0.85);

          Widget piece(String asset, double x, double w) => Positioned(
            left: x,
            bottom: bottom,
            width: w,
            height: h,
            child: Image.asset(
              asset,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true,
              gaplessPlayback: true,
            ),
          );

          return SizedBox(
            width: width,
            height: height,
            child: Opacity(
              opacity: opacity,
              child: Stack(
                children: [
                  // The lines first, a hair under each end, so no seam shows.
                  piece(lineAsset, leftEnd - 1, centreStart - leftEnd + 2),
                  piece(lineAsset, centreEnd - 1, rightStart - centreEnd + 2),
                  piece(leftAsset, left, _leftWidth * k),
                  piece(centreAsset, centreStart, _centreWidth * k),
                  piece(rightAsset, rightStart, _rightWidth * k),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
