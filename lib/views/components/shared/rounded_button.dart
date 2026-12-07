import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../model/app_colors.dart';
import '../../../model/app_constants.dart';
import 'app_theme_of.dart';
import 'compact_layout.dart';
import 'game_style.dart';

class RoundedButton extends StatefulWidget {
  final String label;
  final Function()? onPressed;
  final double height;
  final double fontSize;

  /// Null takes the theme's [AppTheme.buttonBackground].
  final Color? backgroundColor;
  final Color? textColor;
  final Color borderColor;
  final IconData? icon;
  final Widget? leading;

  /// After the label, [leadingGap] away: the docs' Next arrow.
  final Widget? trailing;

  /// The face's corner radius; null takes [AppConstants.buttonRadius].
  final double? radius;
  final bool showLabel;

  /// The face's colour instead of the theme's game colour: [GamePalette.gold]
  /// for a screen's main choice.
  final Color? faceColor;

  /// Between [leading] and the label; the flat header buttons used 7.
  final double leadingGap;

  /// The side padding of the flat button this one replaces; null takes the
  /// usual 12 (10 when compact).
  final double? horizontalPadding;

  /// False when the parent fixes the height, so a tall [leading] is never
  /// squeezed by padding the flat button did not have.
  final bool padVertically;

  /// Null wraps the label; 1 cuts it with an ellipsis, as the header did.
  final int? maxLines;

  /// The height of a menu button whatever its content (owner, 2026-10-20):
  /// as tall as one with a [menuCoinSize] coin, with or without an icon, in
  /// menus and dialogs alike, and not shrunk on a compact screen. [height]
  /// is then ignored.
  final bool menuHeight;

  /// The coin a menu button carries (`AppIcons.styled…(size: 28)`).
  static const double menuCoinSize = 28;

  const RoundedButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.height = AppConstants.buttonHeight,
    this.fontSize = AppConstants.buttonFontSize,
    this.backgroundColor,
    this.textColor,
    this.borderColor = AppColors.transparent,
    this.icon,
    this.leading,
    this.trailing,
    this.radius,
    this.showLabel = true,
    this.faceColor,
    this.leadingGap = AppConstants.sectionGapS,
    this.horizontalPadding,
    this.padVertically = true,
    this.maxLines,
    this.menuHeight = false,
  });

  @override
  State<RoundedButton> createState() => _RoundedButtonState();
}

class _RoundedButtonState extends State<RoundedButton> {
  bool _pressed = false;
  bool _hovered = false;

  void _setPressed(bool pressed) {
    if (_pressed == pressed) {
      return;
    }
    setState(() => _pressed = pressed);
  }

  void _setHovered(bool hovered) {
    if (_hovered == hovered) {
      return;
    }
    setState(() => _hovered = hovered);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final theme = appThemeOf(context);
    final palette = GamePalette.of(theme);
    final compact = isCompactViewport(context);
    final borderWidth = AppConstants.adaptivePanelBorderWidth(context);
    // A menu button: the coin plus the padding and border every button has
    // around its content (8 above and below, the border all round).
    final effectiveHeight = widget.menuHeight
        ? RoundedButton.menuCoinSize + 16 + 2 * borderWidth
        : compact && widget.height >= 44
        ? widget.height - 4
        : widget.height;
    final effectiveFontSize = compact && widget.fontSize >= 14
        ? widget.fontSize - 1
        : widget.fontSize;
    final horizontalPadding =
        widget.horizontalPadding ?? (compact ? 10.0 : 12.0);

    // The face: the theme's game colour, gold for a screen's main choice, red
    // for an action that cannot be taken back. A caller's own background is a
    // shade of the panel colour and gives way to the palette like it.
    final destructive = widget.textColor == AppColors.destructiveActionMuted;
    final face =
        widget.faceColor ?? (destructive ? GamePalette.danger : palette.face);
    final golden =
        widget.faceColor == GamePalette.gold ||
        widget.faceColor == GamePalette.goldSoft;
    final labelOutline = golden
        ? GamePalette.goldOutline
        : destructive
        ? GamePalette.dangerOutline
        : palette.labelOutline;
    final outline = golden || destructive
        ? GamePalette.edgeOf(labelOutline, theme)
        : palette.outline;
    final hoveredFace = _hovered ? shiftLightness(face, 0.04) : face;
    // A caller dims a label by its alpha (an inactive choice); keep that.
    final dimmed = !enabled || (widget.textColor?.a ?? 1) < 0.9;
    final labelColor = GamePalette.labelOn(face)
        .withValues(alpha: dimmed ? 0.5 : 1);
    // Flatter (owner, 2026-10-20: "a little less raised"): 3 / 2, was 4 / 3.
    final lip = effectiveHeight >= 40 ? 3.0 : 2.0;
    // The flat button was its content plus 8 above and below plus its border
    // all round; the game face spends that on its outline and lip instead,
    // and the inner padding takes the rest, so every button keeps the size
    // it had to the fraction of a pixel (owner, 2026-10-19: no size changes).
    const outlineWidth = 2.2;
    final innerVertical = widget.padVertically
        ? (16 + 2 * borderWidth - 2 * outlineWidth - lip) / 2
        : 0.0;
    // An icon alone sits centred on a square face, with no side padding.
    final innerHorizontal = widget.showLabel
        ? horizontalPadding + borderWidth - outlineWidth
        : 0.0;
    final labelStyle = TextStyle(
      color: labelColor,
      fontSize: effectiveFontSize,
      fontWeight: FontWeight.w700,
    );

    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: effectiveHeight,
      ),
      child: Semantics(
        label: widget.label,
        button: true,
        enabled: enabled,
        child: MouseRegion(
          cursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
          onEnter: enabled ? (_) => _setHovered(true) : null,
          onExit: enabled ? (_) => _setHovered(false) : null,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: enabled ? (_) => _setPressed(true) : null,
            onTapCancel: enabled ? () => _setPressed(false) : null,
            onTapUp: enabled ? (_) => _setPressed(false) : null,
            onTap: widget.onPressed,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: effectiveHeight),
              child: GameFace(
                face: enabled ? hoveredFace : shiftLightness(face, -0.08),
                outline: outline,
                radius: widget.radius ?? AppConstants.buttonRadius,
                lip: lip,
                outlineWidth: outlineWidth,
                // Pressing sinks the face into its lip.
                sink: _pressed ? lip - 1 : 0,
                shadows: _pressed ? null : gameDropShadows,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (effectiveHeight - lip - 2 * outlineWidth).clamp(
                      0.0,
                      double.infinity,
                    ),
                  ),
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: innerHorizontal,
                        vertical: innerVertical,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.leading != null) ...[
                            widget.leading!,
                            if (widget.showLabel)
                              SizedBox(width: widget.leadingGap),
                          ] else if (widget.icon != null) ...[
                            Icon(
                              widget.icon,
                              color: labelColor,
                              size: effectiveFontSize,
                            ),
                            if (widget.showLabel)
                              SizedBox(width: widget.leadingGap),
                          ],
                          if (widget.showLabel)
                            Flexible(
                              // one line that does not fit gets smaller, not
                              // cut (a long language); the label keeps its
                              // size in a larger window (owner, 2026-12-03)
                              child: widget.maxLines == 1
                                  ? FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        widget.label,
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        style: labelStyle,
                                        textScaler: TextScaler.noScaling,
                                      ),
                                    )
                                  : Text(
                                      widget.label,
                                      textAlign: TextAlign.center,
                                      maxLines: widget.maxLines,
                                      overflow: widget.maxLines == null
                                          ? null
                                          : TextOverflow.ellipsis,
                                      style: labelStyle,
                                      textScaler: TextScaler.noScaling,
                                    ),
                            ),
                          if (widget.trailing != null) ...[
                            if (widget.showLabel)
                              SizedBox(width: widget.leadingGap),
                            widget.trailing!,
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
