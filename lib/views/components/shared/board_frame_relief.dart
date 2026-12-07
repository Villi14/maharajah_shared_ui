import 'dart:math';

import 'package:flutter/widgets.dart';

import '../../../model/app_constants.dart';

/// The raised frame laid over a board of [size] (square, or [height] high):
/// every board in the app (game, mistake puzzles, position editor) wears the
/// same relief.
class BoardFrameRelief extends StatelessWidget {
  const BoardFrameRelief({
    super.key,
    required this.size,
    required this.frameWidth,
    this.height,
  });

  final double size;
  final double frameWidth;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        size: Size(size, height ?? size),
        painter: _FrameReliefPainter(frameWidth: frameWidth),
      ),
    );
  }
}

/// Raised frame around the board: lit at the top-left, shaded at the
/// bottom-right, with the relief on its outer edge only. Paints only the frame
/// ring, never over the squares. Drawn outside the board's rotation, so the
/// light stays put when the board flips.
class _FrameReliefPainter extends CustomPainter {
  final double frameWidth;

  const _FrameReliefPainter({required this.frameWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final outer = RRect.fromRectAndRadius(
      bounds,
      const Radius.circular(AppConstants.boardOuterRadius),
    );
    final field = bounds.deflate(frameWidth);
    final ring = Path()
      ..fillType = PathFillType.evenOdd
      ..addRRect(outer)
      ..addRect(field);

    canvas.save();
    canvas.clipPath(ring);

    canvas.drawPath(
      ring,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x40FFFFFF), Color(0x00FFFFFF), Color(0x33000000)],
          stops: [0, 0.5, 1],
        ).createShader(bounds),
    );

    // Bright lip along the outer rim at the top-left, dark at the bottom-right.
    final rimWidth = max(1.0, frameWidth / 8);
    canvas.drawRRect(
      outer.deflate(rimWidth / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = rimWidth
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x73FFFFFF), Color(0x00FFFFFF), Color(0x4D000000)],
          stops: [0, 0.5, 1],
        ).createShader(bounds),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(_FrameReliefPainter oldDelegate) =>
      oldDelegate.frameWidth != frameWidth;
}
