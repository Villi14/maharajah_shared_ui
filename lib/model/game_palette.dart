import 'package:flutter/painting.dart';

import 'app_colors.dart';
import 'app_themes.dart';

/// The chunky, game-like look of buttons, panels and badges (owner,
/// 2026-10-19: "like a game, not like an office app"): a dark outline, a lip
/// under the face, a bright rim along the top, white outlined labels.
///
/// Every colour comes from the theme's [AppTheme.glow] — its most saturated
/// colour — pushed to a mid lightness, so each of the twelve themes gets its
/// own set and a light theme its lighter partner. Labels on a game face are
/// white with an outline of [outline]: they sit on this palette, never on the
/// theme's own background, so the light-theme rule for foregrounds
/// (docs/ui/theme_system.md) holds.
class GamePalette {
  GamePalette._(AppTheme theme) {
    final glow = HSLColor.fromColor(theme.glow);
    // Muted (owner, 2026-10-19: "the board is the main thing, nothing may
    // pull the eye from it"): low saturation, a dark theme's face close to
    // its wash, a light theme's outline a soft grey-blue instead of black.
    final light = theme.isLight;
    // A light theme in the gold's own hue (Cream) would paint every button
    // in the gold of the main choice, Play then one of many (1.2:1); there
    // the faces turn to a warm walnut brown, off the gold's hue, less
    // saturated and a step darker, so the gold stands out at a glance.
    final goldHue = HSLColor.fromColor(gold).hue;
    final nearGold = light && (glow.hue - goldHue).abs() < _goldHueSpread;
    final base = nearGold ? glow.withHue(goldHue - 13) : glow;
    final saturation = nearGold ? 0.26 : glow.saturation.clamp(0.16, 0.34);
    final lightness = light ? (nearGold ? 0.44 : 0.50) : 0.32;
    HSLColor at(double l, [double? s]) =>
        base.withSaturation(s ?? saturation).withLightness(l.clamp(0.0, 1.0));
    face = at(lightness).toColor();
    lip = at(lightness - 0.10).toColor();
    // On a light theme a dark outline looks drawn on (owner, 2026-10-19):
    // there the edge is only a shade under the lip, and the labels keep a
    // dark outline of their own so white text still reads.
    outline = light
        ? at(lightness - 0.16, saturation * 0.7).toColor()
        : at(0.10, saturation * 0.8).toColor();
    labelOutline = at(light ? 0.24 : 0.10, saturation * 0.8).toColor();
    // A light theme's recess deep enough for its white labels to read
    // (4.5:1; it was 0.42, under 4.0 on Mint).
    well = at(light ? 0.36 : 0.18).toColor();
    // Panels in the buttons' hue (owner, 2026-10-20: dark panels were near
    // black, light ones plain white): a light theme's a pale tint of the face,
    // a dark theme's a deep shade of it, so theme text still reads on them.
    panel = (light ? at(0.86) : at(0.21)).toColor().withValues(alpha: 0.94);
    // The raised tab of a segmented control, a step above the face. A dark
    // theme's tab keeps white lettering like the rest of its screen, so a
    // step that would drop white under 4.5:1 (Emerald) is made smaller.
    final faceHsl = HSLColor.fromColor(face);
    Color above(double step) => faceHsl
        .withLightness((faceHsl.lightness + step).clamp(0.0, 1.0))
        .toColor();
    var tabFace = above(0.10);
    if (!light) {
      for (final step in const [0.08, 0.06, 0.04, 0.02, 0.0]) {
        if (contrast(const Color(0xFFFFFFFF), tabFace) >= minLabelContrast) {
          break;
        }
        tabFace = above(step);
      }
    }
    tab = tabFace;
  }

  static final Expando<GamePalette> _cache = Expando<GamePalette>();

  /// How near in hue to [gold] a light theme's faces may be before they
  /// are greyed (degrees).
  static const double _goldHueSpread = 25;

  static GamePalette of(AppTheme theme) =>
      _cache[theme] ??= GamePalette._(theme);

  /// A button's face, a panel's face.
  late final Color face;

  /// The band under a face that shows its thickness.
  late final Color lip;

  /// Around every face, panel and badge.
  late final Color outline;

  /// Around a white label on a face; on a dark theme the same as [outline].
  late final Color labelOutline;

  /// A recess: the track of a segmented control, the inside of a counter.
  late final Color well;
  late final Color wellText;

  /// The raised tab of a segmented control.
  late final Color tab;

  /// The fill of a panel: [AppTheme.panelBackground].
  late final Color panel;

  /// The main choice of a screen (Play): the same gold in every theme, an
  /// old brass rather than a bright yellow.
  static const Color gold = Color(0xFFC29A45);
  static const Color goldOutline = Color(0xFF3B2A0C);

  /// [gold] paler: the step back beside a gold step forward (the docs'
  /// walkthroughs), so the pair reads as one pager.
  static const Color goldSoft = Color(0xFFD6BA80);

  /// The icon coins: eight jewel tones of one strength (owner, 2026-10-20:
  /// all-brass coins were too yellow; the old ones were random in strength).
  /// Saturation 0.34-0.44 (slate 0.16), lightness set so all eight have the
  /// same luminance (0.15), so each reads as its own colour and none shouts.
  /// Indigo, rose and slate were added so the About screen's seven buttons
  /// each have their own (owner, 2026-10-20: colours repeated). No copper or
  /// amber: it vanished on the brown faces (Cream, Walnut) and read yellow.
  /// An icon takes the tone of what it means; [coinGarnet] only for what
  /// ends or deletes.
  static const Color coinSapphire = Color(0xFF436EA5);
  static const Color coinEmerald = Color(0xFF367859);
  static const Color coinTeal = Color(0xFF36757E);
  static const Color coinAmethyst = Color(0xFF8558AD);
  static const Color coinIndigo = Color(0xFF6164B5);
  static const Color coinRose = Color(0xFFAC4A78);
  static const Color coinSlate = Color(0xFF5C6E7F);
  static const Color coinGarnet = Color(0xFFB6474E);

  /// Rename's coin (owner, 2026-10-20: Share and Rename were both blue in a
  /// saved game's row; asked for orange or yellow). Brighter than the eight:
  /// at their strength orange turns copper-brown and yellow olive.
  static const Color coinOrange = Color(0xFFB8682A);

  /// A destructive action's face.
  static const Color danger = Color(0xFFA85A4E);
  static const Color dangerOutline = Color(0xFF341410);

  /// The label and glyph colour on [face]: [light] where it reads (WCAG
  /// 4.5:1), then pure white, else a deep shade of the face's own hue (owner,
  /// 2026-10-20: white on the light themes' faces and on the gold was too
  /// faint). Where [light] already read, nothing changes.
  static Color labelOn(Color face, {Color light = AppColors.white}) =>
      _labels[(face.toARGB32(), light.toARGB32())] ??= _labelOn(
        face.withValues(alpha: 1),
        light,
      );

  static final Map<(int, int), Color> _labels = {};

  static Color _labelOn(Color face, Color light) {
    for (final candidate in [light, const Color(0xFFFFFFFF)]) {
      if (contrast(candidate, face) >= minLabelContrast) return candidate;
    }
    final hsl = HSLColor.fromColor(face);
    final saturation = hsl.saturation.clamp(0.0, 0.45);
    for (var l = 0.22; l > 0; l -= 0.01) {
      final dark = hsl.withSaturation(saturation).withLightness(l).toColor();
      if (contrast(dark, face) >= minLabelContrast) return dark;
    }
    return const Color(0xFF000000);
  }

  /// [color] with its hue kept, moved towards white (on a face that takes
  /// light lettering) or black until it reaches [min]:1 on [background].
  /// Where it already reads, nothing changes; its alpha stays.
  static Color tintOn(
    Color color,
    Color background, {
    double min = minGlyphContrast,
  }) {
    final ground = background.withValues(alpha: 1);
    final solid = color.withValues(alpha: 1);
    final end = labelOn(ground).computeLuminance() > ground.computeLuminance()
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF000000);
    for (var step = 0; step < 20; step++) {
      final tint = Color.lerp(solid, end, step / 20)!;
      if (contrast(tint, ground) >= min) {
        return tint.withValues(alpha: color.a);
      }
    }
    return end.withValues(alpha: color.a);
  }

  /// A coloured glyph on a button's face: over the 3:1 WCAG asks of icons,
  /// under the text's 4.5:1 so it keeps its colour.
  static const double minGlyphContrast = 3.6;

  /// WCAG AA for ordinary text.
  static const double minLabelContrast = 4.5;

  /// The WCAG contrast ratio of [a] against [b].
  static double contrast(Color a, Color b) {
    final la = a.computeLuminance(), lb = b.computeLuminance();
    return la > lb ? (la + 0.05) / (lb + 0.05) : (lb + 0.05) / (la + 0.05);
  }

  /// [fixed] (a gold or danger outline) as an edge in [theme]: on a light
  /// theme lifted to a shade under the face, like [outline].
  static Color edgeOf(Color fixed, AppTheme theme) => theme.isLight
      ? HSLColor.fromColor(fixed).withLightness(0.36).toColor()
      : fixed;
}
