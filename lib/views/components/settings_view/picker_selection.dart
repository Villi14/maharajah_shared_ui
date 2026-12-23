import 'package:flutter/widgets.dart';

import '../../../model/app_constants.dart';
import '../../../model/app_themes.dart';
import '../shared/game_style.dart';

/// The raised tab behind the chosen row of a picker wheel, like the chosen
/// tab of a segmented control. It lies under the [wheel], whose own overlay
/// is off: that one is painted over the words, so it could only be a faint
/// film.
class PickerSelection extends StatelessWidget {
  const PickerSelection({super.key, required this.theme, required this.wheel});

  final AppTheme theme;
  final Widget wheel;

  /// The words of a row: lettered for the tab while it is the chosen one.
  static TextStyle rowStyle(AppTheme theme, {required bool selected}) =>
      TextStyle(
        fontSize: 16,
        color: selected
            ? GamePalette.labelOn(
                GamePalette.of(theme).tab,
                light: const Color(0xFFFFFFFF),
              )
            : theme.foreground,
      );

  @override
  Widget build(BuildContext context) {
    final palette = GamePalette.of(theme);
    return Stack(
      fit: StackFit.expand,
      children: [
        Center(
          child: Padding(
            // The margin of Cupertino's own overlay.
            padding: const EdgeInsets.symmetric(horizontal: 9),
            child: SizedBox(
              height: AppConstants.pickerItemExtent,
              width: double.infinity,
              child: GameFace(
                face: palette.tab,
                outline: palette.outline,
                radius: 8,
                lip: 2,
                outlineWidth: 1,
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
        wheel,
      ],
    );
  }
}
