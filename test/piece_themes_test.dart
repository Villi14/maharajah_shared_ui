import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/piece_themes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final theme in pieceThemes) {
    test('the $theme set has a drawable SVG for every piece', () async {
      for (final piece in themedPieces) {
        for (final white in [true, false]) {
          final path = pieceThemeAssetPath(theme, piece, white: white);
          final svg = await rootBundle.loadString(path);
          final info = await vg.loadPicture(SvgStringLoader(svg), null);
          expect(info.size, const Size(72, 72), reason: path);
          info.picture.dispose();
        }
      }
    });

    test('the $theme set fills the square like the other sets', () async {
      for (final piece in themedPieces) {
        for (final white in [true, false]) {
          final path = pieceThemeAssetPath(theme, piece, white: white);
          final svg = await rootBundle.loadString(path);
          final info = await vg.loadPicture(SvgStringLoader(svg), null);
          final extent = await _longestSide(info.picture);
          info.picture.dispose();
          // the Noto pawns are broad, so they are drawn smaller on purpose
          final smallPawn = piece == 'pawn' && theme.startsWith('Noto');
          expect(
            extent,
            smallPawn ? inInclusiveRange(60, 63) : greaterThanOrEqualTo(70),
            reason: path,
          );
        }
      }
    });
  }
}

/// The longer side of the painted area, in pixels of the 72 x 72 canvas.
Future<int> _longestSide(ui.Picture picture) async {
  const size = 72;
  final image = await picture.toImage(size, size);
  final data = (await image.toByteData())!;
  image.dispose();
  var left = size, top = size, right = -1, bottom = -1;
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      if (data.getUint8((y * size + x) * 4 + 3) < 26) continue;
      left = math.min(left, x);
      top = math.min(top, y);
      right = math.max(right, x);
      bottom = math.max(bottom, y);
    }
  }
  return math.max(right - left, bottom - top) + 1;
}
