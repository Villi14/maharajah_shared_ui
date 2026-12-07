import 'package:flutter/widgets.dart';

import '../../../model/app_colors.dart';
import '../../../model/app_themes.dart';
import '../../../shared_assets.dart';

/// The wash itself (trial, 2026-10-20): a mottled backdrop lit from the top
/// centre, from one grey stencil, [asset], tinted per theme.
///
/// The stencil holds only light and shade. A colour matrix maps its black to
/// a deep tone of the theme's gradient and its white to a light one, so the
/// one picture gives every theme its own colour. It is the whole wash of a
/// screen: the theme's gradient is only the source of its two tones now.
/// The glow orbs and the gilt border paint on top. Nothing in it takes
/// space, so no layout moves.
class BackgroundPattern extends StatelessWidget {
  const BackgroundPattern({super.key, required this.theme});

  final AppTheme theme;

  static const String asset =
      '${sharedAssetPrefix}assets/textures/backdrop.jpg';

  /// The face of every dialog (owner, 2026-10-28): a stencil of its own, the
  /// owner's darker mottled card. The screens keep [asset] (tried on them
  /// too the same day and turned down).
  static const String dialogAsset =
      '${sharedAssetPrefix}assets/textures/dialog_backdrop.jpg';

  /// A dialog's fill under [dialogImage]: the stencil's average tone, for
  /// the moment before it has loaded.
  static Color dialogColor(AppTheme theme) {
    final (shade, light) = _tones(theme);
    return Color.lerp(shade, light, 0.36)!;
  }

  /// [dialogAsset] tinted like the wash. Shown whole ([BoxFit.cover] on a dialog keeps
  /// nearly all of it), so the light and the dark corner frame the dialog
  /// the way the wash frames a screen; it takes the decoration's rounded
  /// corners.
  static DecorationImage dialogImage(AppTheme theme) {
    final (shade, light) = _tones(theme);
    return DecorationImage(
      image: const AssetImage(dialogAsset),
      fit: BoxFit.cover,
      alignment: Alignment.topCenter,
      colorFilter: ColorFilter.matrix(_ramp(shade, light)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final (shade, light) = _tones(theme);
    return IgnorePointer(
      child: RepaintBoundary(
        child: DecoratedBox(
          decoration: BoxDecoration(
            // The stencil's average tone, for the moment before it has
            // loaded on the first screen of a run; the screens draw no
            // gradient of their own under it any more.
            color: Color.lerp(shade, light, 0.36),
            image: DecorationImage(
              image: const AssetImage(dialogAsset),
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              colorFilter: ColorFilter.matrix(_ramp(shade, light)),
            ),
          ),
        ),
      ),
    );
  }

  /// The darkest and the lightest stop of the theme's gradient, pushed a
  /// little further apart so the stencil keeps its depth: a dark theme gets
  /// deeper shadow, a light one brighter light.
  static (Color, Color) _tones(AppTheme theme) {
    final stops = [...theme.background.colors]
      ..sort((a, b) => a.computeLuminance().compareTo(b.computeLuminance()));
    final darkest = stops.first;
    final lightest = stops.last;
    return theme.isLight
        ? (
            Color.lerp(darkest, AppColors.black, 0.10)!,
            Color.lerp(lightest, AppColors.white, 0.45)!,
          )
        : (
            Color.lerp(darkest, AppColors.black, 0.35)!,
            Color.lerp(lightest, AppColors.white, 0.06)!,
          );
  }

  /// Grey in, [shade]..[light] out: each output channel reads the stencil's
  /// red (all three are equal) and lerps between the two tones.
  static List<double> _ramp(Color shade, Color light) => [
    light.r - shade.r, 0, 0, 0, shade.r * 255, //
    light.g - shade.g, 0, 0, 0, shade.g * 255, //
    light.b - shade.b, 0, 0, 0, shade.b * 255, //
    0, 0, 0, 1, 0,
  ];
}
