import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../l10n/shared_localizations.dart';
import '../../../logic/platform_support.dart';
import '../../../model/app_constants.dart';
import '../../../model/app_themes.dart';
import '../../../shared_ui_host.dart';
import 'app_icons.dart';
import 'compact_layout.dart';
import 'header_icon_button.dart';
import 'menu_button.dart';
import 'rounded_button.dart';

class DesktopTopActions extends StatelessWidget {
  final AppTheme theme;
  final bool showDocs;
  final bool showSettings;

  const DesktopTopActions({
    super.key,
    required this.theme,
    this.showDocs = true,
    this.showSettings = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!showDocs && !showSettings) {
      return const SizedBox.shrink();
    }
    final l10n = SharedLocalizations.of(context);
    // In a desktop window they grow as the screen's own buttons do.
    final scale = isDesktopPlatform()
        ? desktopButtonScale(context)
        : MediaQuery.textScalerOf(context).scale(1.0);
    final phone = isPhoneViewport(context);
    final actionHeight = 44.0 * scale;
    final minActionWidth = actionHeight;
    final gap = AppConstants.sectionGapS * scale;

    return LayoutBuilder(
      builder: (context, constraints) {
        final actionsCount = (showDocs ? 1 : 0) + (showSettings ? 1 : 0);
        final totalGap = (actionsCount > 1) ? gap : 0.0;
        final maxActionWidth = phone || !constraints.hasBoundedWidth
            ? 180.0 * scale
            : ((constraints.maxWidth - totalGap) / actionsCount).clamp(
                minActionWidth,
                200.0 * scale,
              );

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showDocs)
              Flexible(
                child: _DesktopHeaderAction(
                  key: const ValueKey('desktop-top-docs-action'),
                  theme: theme,
                  label: l10n.docs,
                  maxWidth: maxActionWidth,
                  height: actionHeight,
                  containerKey: const ValueKey('desktop-top-docs-container'),
                  // A phone's carries the plain glyph, as every top-bar button
                  // there does; the coin goes with the label.
                  icon: phone
                      ? AppIcons.docs(
                          color: HeaderIconButton.glyphColor(
                            theme,
                            const Color(0xFF64D2B4),
                          ),
                          size: 24,
                          strokeScale: 1.35,
                        )
                      : AppIcons.styledDocs(size: 30, iconSize: 18),
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: SharedUiHost.of(context).docsPage,
                      ),
                    );
                  },
                ),
              ),
            if (showDocs && showSettings) SizedBox(width: gap),
            if (showSettings)
              Flexible(
                child: _DesktopHeaderAction(
                  key: const ValueKey('desktop-top-settings-action'),
                  theme: theme,
                  label: l10n.settings,
                  maxWidth: maxActionWidth,
                  height: actionHeight,
                  containerKey: const ValueKey(
                    'desktop-top-settings-container',
                  ),
                  icon: phone
                      ? AppIcons.settings(
                          color: HeaderIconButton.glyphColor(
                            theme,
                            const Color(0xFFB4B4DC),
                          ),
                          size: 24,
                          strokeScale: 1.35,
                        )
                      : AppIcons.styledSettings(size: 30, iconSize: 18),
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: SharedUiHost.of(context).settingsPage,
                      ),
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

class _DesktopHeaderAction extends StatelessWidget {
  final AppTheme theme;
  final String label;
  final double maxWidth;
  final double height;
  final Key containerKey;
  final Widget icon;
  final VoidCallback onPressed;

  const _DesktopHeaderAction({
    super.key,
    required this.theme,
    required this.label,
    required this.maxWidth,
    required this.height,
    required this.containerKey,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final showLabel = !isPhoneViewport(context);

    // The same game button as every other action, held to the header's
    // fixed height; on a phone it is a square with the icon alone.
    return ConstrainedBox(
      key: containerKey,
      constraints: BoxConstraints(
        minWidth: height,
        maxWidth: showLabel ? maxWidth : height,
      ),
      child: SizedBox(
        height: height,
        child: RoundedButton(
          label,
          height: height,
          leading: icon,
          showLabel: showLabel,
          // The flat header button's own spacing, so nothing moves.
          leadingGap: 7,
          horizontalPadding: 10,
          padVertically: false,
          maxLines: 1,
          onPressed: onPressed,
        ),
      ),
    );
  }
}
