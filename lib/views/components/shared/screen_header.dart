import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:provider/provider.dart';

import '../../../model/app_constants.dart';
import '../../../model/appearance_model.dart';
import 'app_theme_of.dart';
import 'compact_layout.dart';
import 'desktop_top_actions.dart';

class ScreenHeader extends StatelessWidget {
  static const _mobileBackButtonSize = 34.0;
  static const _mobileTitleGapFromBack = 10.0;
  final String title;
  final VoidCallback? onBack;
  final bool desktop;
  final bool showBackButton;
  final Widget? trailing;
  final double? desktopTitleWidth;
  final bool balanceMobileSlots;
  final double? mobileRightPadding;
  final double? mobileTitleFontSize;
  final double? mobileBackOffsetX;
  final int mobileTitleMaxLines;
  final double? mobileHeaderHeight;
  final bool showDocs;
  final bool showSettings;

  const ScreenHeader({
    super.key,
    required this.title,
    this.onBack,
    required this.desktop,
    this.showBackButton = true,
    this.trailing,
    this.desktopTitleWidth,
    this.balanceMobileSlots = true,
    this.mobileRightPadding,
    this.mobileTitleFontSize,
    this.mobileBackOffsetX,
    this.mobileTitleMaxLines = 1,
    this.mobileHeaderHeight,
    this.showDocs = true,
    this.showSettings = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = appThemeOf(context);
    final scale = MediaQuery.textScalerOf(context).scale(1.0);
    final compact = isCompactViewport(context);
    final phone = isPhoneViewport(context);
    final effectiveMobileBackOffsetX = (mobileBackOffsetX ?? 0) * scale;
    final backButtonSize = (compact ? 31.0 : _mobileBackButtonSize) * scale;
    final sideSlotWidth =
        (balanceMobileSlots
            ? mobileRightPadding ?? (compact ? 31.0 : _mobileBackButtonSize)
            : (compact ? 31.0 : _mobileBackButtonSize)) *
        scale;
    final titleGap = (compact ? 8.0 : _mobileTitleGapFromBack) * scale;
    final headerHeight =
        (mobileHeaderHeight ??
            (compact
                ? (mobileTitleMaxLines > 1 ? 48.0 : 36.0)
                : (mobileTitleMaxLines > 1 ? 54.0 : 41.0))) *
        scale;
    final effectiveTitleFontSize =
        mobileTitleFontSize ?? AppConstants.mobileScreenTitleFontSize;

    if (desktop) {
      final effectiveHeaderHeight =
          AppConstants.desktopBoardHeaderHeight * scale;
      final appModel = _maybeAppearanceOf(context);

      final showTopActions = showDocs || showSettings;
      final topActions = showTopActions
          ? (appModel == null
                ? (trailing is DesktopTopActions ? trailing : null)
                : DesktopTopActions(
                    theme: appModel.theme,
                    showDocs: showDocs,
                    showSettings: showSettings,
                  ))
          : null;

      final trailingActions = _DesktopHeaderTrailingActions(
        extra: trailing is DesktopTopActions ? null : trailing,
        topActions: topActions,
      );
      final titleWidget = Text(
        title,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: theme.foreground,
          fontSize: AppConstants.desktopScreenTitleFontSize,
          fontWeight: FontWeight.w700,
          height: 1.2,
        ),
      );
      return SizedBox(
        height: effectiveHeaderHeight,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final leftSlotWidth = showBackButton
                ? AppConstants.desktopHeaderActionSize * scale
                : 0.0;
            final desiredTrailingWidth = trailingActions.desiredWidth(scale);
            final minTitleWidth = title.trim().isEmpty ? 0.0 : 80.0 * scale;
            final trailingWidth = trailingActions.isEmpty
                ? leftSlotWidth
                : (constraints.maxWidth - leftSlotWidth - minTitleWidth)
                      .clamp(0.0, desiredTrailingWidth)
                      .toDouble();

            return Row(
              children: [
                SizedBox(
                  width: leftSlotWidth,
                  height: effectiveHeaderHeight,
                  child: Center(
                    child: showBackButton
                        ? CupertinoButton(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            onPressed: onBack,
                            child: Icon(
                              CupertinoIcons.back,
                              color: theme.foregroundStrong,
                              size: 24 * scale,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: desktopTitleWidth == null
                        ? titleWidget
                        : ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: desktopTitleWidth!,
                            ),
                            child: Center(child: titleWidget),
                          ),
                  ),
                ),
                SizedBox(
                  width: trailingWidth,
                  height: effectiveHeaderHeight,
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: trailingActions,
                  ),
                ),
              ],
            );
          },
        ),
      );
    }

    final Widget trailingSlot;
    final effectiveMobileRightPadding = mobileRightPadding;
    if (effectiveMobileRightPadding != null) {
      trailingSlot = SizedBox(
        width: effectiveMobileRightPadding * scale,
        child: Align(
          alignment: AlignmentDirectional.centerEnd,
          child: trailing == null
              ? const SizedBox.shrink()
              : FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerEnd,
                  child: trailing!,
                ),
        ),
      );
    } else {
      trailingSlot = trailing == null
          ? SizedBox(width: backButtonSize)
          : Flexible(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: trailing,
              ),
            );
    }

    return SizedBox(
      height: headerHeight,
      child: Row(
        children: [
          SizedBox(
            width: sideSlotWidth,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Transform.translate(
                offset: Offset(effectiveMobileBackOffsetX, 0),
                child: showBackButton
                    ? CupertinoButton(
                        padding: EdgeInsets.zero,
                        minimumSize: Size(backButtonSize, backButtonSize),
                        onPressed: onBack,
                        child: Icon(
                          CupertinoIcons.back,
                          color: theme.foregroundStrong,
                          size: compact ? 20 : 22,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ),
          SizedBox(width: titleGap),
          Expanded(
            child: phone
                ? mobileTitleMaxLines > 1
                      ? Text(
                          title,
                          textAlign: TextAlign.center,
                          maxLines: mobileTitleMaxLines,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: theme.foreground,
                            fontSize: effectiveTitleFontSize,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                          ),
                        )
                      : FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.center,
                          child: Text(
                            title,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            style: TextStyle(
                              color: theme.foreground,
                              fontSize: effectiveTitleFontSize,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        )
                : Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.foreground,
                      fontSize: effectiveTitleFontSize,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
          ),
          SizedBox(width: titleGap),
          trailingSlot,
        ],
      ),
    );
  }
}

AppearanceModel? _maybeAppearanceOf(BuildContext context) {
  try {
    return Provider.of<AppearanceModel>(context, listen: false);
  } on ProviderNotFoundException {
    return null;
  }
}

class _DesktopHeaderTrailingActions extends StatelessWidget {
  static const _topActionsWidth = (200.0 * 2) + AppConstants.sectionGapS;
  static const _extraActionWidth = 240.0;

  final Widget? extra;
  final Widget? topActions;

  const _DesktopHeaderTrailingActions({
    required this.extra,
    required this.topActions,
  });

  bool get isEmpty => extra == null && topActions == null;

  double desiredWidth(double scale) {
    if (isEmpty) {
      return AppConstants.desktopHeaderActionSize * scale;
    }
    var width = 0.0;
    if (extra != null) {
      width += _extraActionWidth * scale;
    }
    if (topActions != null) {
      if (width > 0) {
        width += AppConstants.sectionGapS;
      }
      final showBoth =
          topActions is DesktopTopActions &&
          (topActions as DesktopTopActions).showDocs &&
          (topActions as DesktopTopActions).showSettings;

      width += (showBoth ? _topActionsWidth : 200.0) * scale;
    }
    return width;
  }

  @override
  Widget build(BuildContext context) {
    if (isEmpty) {
      return const SizedBox.shrink();
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.max,
      children: [
        if (extra != null) ...[
          Flexible(
            flex: 1,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerEnd,
                child: extra!,
              ),
            ),
          ),
          const SizedBox(width: AppConstants.sectionGapS),
        ],
        if (topActions != null)
          Flexible(
            flex: extra == null ? 1 : 2,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: topActions!,
            ),
          ),
      ],
    );
  }
}
