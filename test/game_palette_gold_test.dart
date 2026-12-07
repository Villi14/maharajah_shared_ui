import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/model/game_palette.dart';

/// The gold of the main choice (Play) stands out from a theme's own buttons
/// (2026-10-20: on Cream every face was the gold's own bronze, 1.2:1).
void main() {
  for (final theme in themeList) {
    test('${theme.name}: the gold button differs from the plain ones', () {
      final face = GamePalette.of(theme).face;
      final hue =
          (HSLColor.fromColor(face).hue -
                  HSLColor.fromColor(GamePalette.gold).hue)
              .abs();
      final apart =
          hue >= 12 || GamePalette.contrast(GamePalette.gold, face) >= 1.4;
      expect(apart, isTrue, reason: 'face $face beside ${GamePalette.gold}');
    });
  }

  // The icon coins are one family: the same strength, none yellow (owner,
  // 2026-10-20: all-brass coins were too yellow).
  for (final coin in const [
    GamePalette.coinSapphire,
    GamePalette.coinEmerald,
    GamePalette.coinTeal,
    GamePalette.coinAmethyst,
    GamePalette.coinIndigo,
    GamePalette.coinRose,
    GamePalette.coinSlate,
    GamePalette.coinGarnet,
  ]) {
    test('coin $coin: one strength with the rest, not yellow', () {
      expect(coin.computeLuminance(), inInclusiveRange(0.13, 0.17));
      final hue = HSLColor.fromColor(coin).hue;
      expect(hue < 30 || hue > 70, isTrue, reason: 'hue $hue');
    });
  }
}
