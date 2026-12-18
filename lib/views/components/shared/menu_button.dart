import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../logic/platform_support.dart';
import '../../../model/app_colors.dart';
import '../../../model/app_constants.dart';
import 'rounded_button.dart';

/// How much taller a screen's buttons are in a large desktop window: the
/// window against 1024x768, at most [maxDesktopButtonScale]. 1 on phones and
/// tablets. It is the window's size, not the text scale, so every app gives
/// the same buttons whatever limit it puts on its text.
double desktopButtonScale(BuildContext context) {
  if (!isDesktopPlatform()) return 1;
  final size = MediaQuery.sizeOf(context);
  return math
      .min(size.width / 1024, size.height / 768)
      .clamp(1.0, maxDesktopButtonScale);
}

const double maxDesktopButtonScale = 1.4;

/// A button that stands on a screen and is as wide as its column: the menu
/// height, growing with a desktop window so it does not turn into a thin
/// strip. Dialogs keep a fixed width, so theirs stay
/// `RoundedButton(menuHeight: true)`. The label keeps its size.
class MenuButton extends StatelessWidget {
  const MenuButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.fontSize = AppConstants.buttonFontSize,
    this.backgroundColor,
    this.textColor,
    this.borderColor = AppColors.transparent,
    this.leading,
    this.faceColor,
    this.showLabel = true,
  });

  final String label;
  final Function()? onPressed;
  final double fontSize;
  final Color? backgroundColor;
  final Color? textColor;
  final Color borderColor;

  /// A coin of [RoundedButton.menuCoinSize]; it grows with the button.
  final Widget? leading;
  final Color? faceColor;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final scale = desktopButtonScale(context);
    final grown = scale > 1;
    final baseHeight =
        RoundedButton.menuCoinSize +
        16 +
        2 * AppConstants.adaptivePanelBorderWidth(context);
    return RoundedButton(
      label,
      menuHeight: !grown,
      height: baseHeight * scale,
      fontSize: fontSize,
      backgroundColor: backgroundColor,
      textColor: textColor,
      borderColor: borderColor,
      faceColor: faceColor,
      showLabel: showLabel,
      leading: leading == null
          ? null
          : ScaledCoin(
              size: RoundedButton.menuCoinSize,
              scale: scale,
              child: leading!,
            ),
      onPressed: onPressed,
    );
  }
}

/// [child], a square icon of [size], drawn [scale] times larger.
class ScaledCoin extends StatelessWidget {
  const ScaledCoin({
    super.key,
    required this.size,
    required this.scale,
    required this.child,
  });

  final double size;
  final double scale;
  final Widget child;

  @override
  Widget build(BuildContext context) => scale == 1
      ? child
      : SizedBox.square(
          dimension: size * math.max(scale, 1),
          child: FittedBox(
            // A smaller child (a spinner) keeps its share of the coin.
            child: SizedBox.square(
              dimension: size,
              child: Center(child: child),
            ),
          ),
        );
}
