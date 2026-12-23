import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../model/app_constants.dart';
import '../../../model/app_themes.dart';
import '../../../model/game_palette.dart';
import 'rounded_button.dart';

/// An icon alone in a phone screen's top bar: the same game button as every
/// other on the screen, carrying the plain glyph with no coin around it
/// (owner, 2026-10-20). The editor's Reset/Clear/Exit and the game's
/// Share/Exit share it.
class HeaderIconButton extends StatelessWidget {
  const HeaderIconButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.size = AppConstants.headerIconButtonSize,
  });

  /// A glyph's [color] made to read on the theme's game face, whichever way
  /// the face needs it: darkened for every light theme it was as faint as
  /// 1.4:1 on Cream's brown.
  static Color glyphColor(AppTheme theme, Color color) =>
      GamePalette.tintOn(color, GamePalette.of(theme).face);

  final String label;
  final Widget icon;
  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: RoundedButton(
        label,
        height: size,
        showLabel: false,
        padVertically: false,
        leading: icon,
        onPressed: onPressed,
      ),
    );
  }
}
