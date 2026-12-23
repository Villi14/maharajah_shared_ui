import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../model/app_colors.dart';
import '../../../model/app_constants.dart';
import '../../../model/app_themes.dart';
import 'panel_shadow.dart';

/// A row of a list of games: gold while selected, the words on the left take
/// the tap, the icon buttons stand on the right. The list decides what a tap
/// means; saved games and "Your mistakes" both select first and open second.
class SelectableCard extends StatelessWidget {
  const SelectableCard({
    super.key,
    required this.theme,
    required this.selected,
    required this.onTap,
    required this.actions,
    required this.child,
    this.tapKey,
  });

  final AppTheme theme;
  final bool selected;
  final VoidCallback onTap;
  final List<Widget> actions;
  final Widget child;

  /// On the part that takes the tap, for tests.
  final Key? tapKey;

  /// The colour of a text on the card: gold while selected.
  static Color textColor(
    AppTheme theme,
    bool selected, {
    double alpha = 1,
    required Color fallback,
  }) => selected ? theme.selectedGold.withValues(alpha: alpha) : fallback;

  @override
  Widget build(BuildContext context) {
    const gold = AppColors.selectedCardGoldBackground;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      padding: const EdgeInsets.all(
        AppConstants.gamePanelHorizontalPadding + 2,
      ),
      decoration: BoxDecoration(
        color: selected ? gold.withValues(alpha: 0.18) : theme.panelBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? gold.withValues(alpha: 0.45) : theme.panelBorder,
          width: selected ? 1.5 : 1,
        ),
        boxShadow: panelShadowsOf(theme),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: GestureDetector(
              key: tapKey,
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: child,
            ),
          ),
          const SizedBox(width: AppConstants.sectionGapS),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (index, action) in actions.indexed) ...[
                if (index > 0) const SizedBox(width: 8),
                action,
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// An icon button on a [SelectableCard].
class CardActionButton extends StatelessWidget {
  const CardActionButton({
    super.key,
    required this.onPressed,
    required this.icon,
  });

  final VoidCallback onPressed;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: const Size(36, 36),
      onPressed: onPressed,
      child: icon,
    );
  }
}
