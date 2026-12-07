import 'dart:ui';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';

/// WCAG relative contrast between two opaque colours.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

/// Every surface text is drawn on: each stop of the screen wash, and the
/// panel laid over each stop.
List<Color> _surfaces(AppTheme theme) => [
  for (final stop in theme.background.colors) ...[
    stop,
    Color.alphaBlend(theme.panelBackground, stop),
  ],
];

void main() {
  test('dark themes come first, then their light partners; dark ones keep light text', () {
    expect(themeList.map((t) => t.name), [
      'Ocean',
      'Walnut',
      'Emerald',
      'Slate',
      'Midnight',
      'Contrast',
      'Sky',
      'Cream',
      'Mint',
      'Mist',
      'Lavender',
      'Paper',
    ]);
    final half = themeList.length ~/ 2;
    for (var i = 0; i < themeList.length; i++) {
      expect(themeList[i].isLight, i >= half, reason: themeList[i].name);
    }
    for (final theme in themeList.where((t) => !t.isLight)) {
      expect(theme.foreground, AppColors.white, reason: theme.name);
      expect(theme.foregroundStrong, AppColors.overlayForeground);
    }
  });

  test('theme text stays readable on every surface of its theme', () {
    // Body text on the wash and on panels. The bar is WCAG AA for normal
    // text; the muted tone only has to clear the large-text bar.
    for (final theme in themeList) {
      for (final surface in _surfaces(theme)) {
        final mutedText = Color.alphaBlend(theme.mutedText, surface);
        expect(
          _contrast(theme.foreground, surface),
          greaterThanOrEqualTo(4.5),
          reason: '${theme.name} foreground on $surface',
        );
        expect(
          _contrast(theme.foregroundMuted, surface),
          greaterThanOrEqualTo(3.0),
          reason: '${theme.name} muted foreground on $surface',
        );
        expect(
          _contrast(mutedText, surface),
          greaterThanOrEqualTo(3.0),
          reason: '${theme.name} muted text on $surface',
        );
      }
    }
  });
}
