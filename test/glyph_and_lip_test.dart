import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/model/game_palette.dart';
import 'package:maharajah_shared_ui/views/components/shared/header_icon_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/panel_shadow.dart';

/// The phone header's coloured glyphs measured 1.4-2.3:1 on Cream's brown
/// and the red ones 2.2:1 on Ocean; the lip under a light panel was black
/// film, a cold grey on a warm wash.
void main() {
  const glyphs = {
    'docs': Color(0xFF64D2B4),
    'settings': Color(0xFFB4B4DC),
    'share': Color(0xFF8CBEFF),
    'reset': Color(0xFFB4C8FF),
    'clear': Color(0xFFE66464),
    'exit': Color(0xFFE6614A),
  };

  for (final theme in themeList) {
    test('${theme.name}: header glyphs stand out from their button', () {
      final face = GamePalette.of(theme).face;
      for (final MapEntry(:key, :value) in glyphs.entries) {
        expect(
          GamePalette.contrast(HeaderIconButton.glyphColor(theme, value), face),
          greaterThanOrEqualTo(GamePalette.minGlyphContrast),
          reason: key,
        );
      }
    });

    test('${theme.name}: the panel lip', () {
      final shadows = panelShadowsOf(theme);
      if (!theme.isLight) {
        expect(shadows, panelShadows);
        return;
      }
      // The same geometry, only the colour is the theme's.
      expect(shadows.first.offset, panelShadows.first.offset);
      expect(shadows.first.blurRadius, 0);
      expect(shadows.last, panelShadows.last);
      final lip = HSLColor.fromColor(shadows.first.color);
      final face = HSLColor.fromColor(GamePalette.of(theme).face);
      expect(lip.hue, closeTo(face.hue, 3));
      expect(lip.saturation, greaterThan(0.05));
    });
  }

  test('tintOn leaves a colour that already reads, and keeps its alpha', () {
    const dark = Color(0xFF102030);
    const pale = Color(0x80B4C8FF);
    expect(GamePalette.tintOn(pale, dark), pale);
    expect(
      GamePalette.tintOn(const Color(0x80204060), dark).a,
      closeTo(0.5, 0.01),
    );
  });
}
