import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../model/app_colors.dart';
import '../../../model/game_palette.dart';
import '../shared/app_theme_of.dart';

/// One switch row of the Settings options: label, subtitle and the switch.
class ToggleRow extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color color;
  final Color mutedColor;
  final Color dividerColor;
  final Color activeTrackColor;
  final Color inactiveTrackColor;
  final bool showDivider;

  const ToggleRow({
    super.key,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    required this.color,
    required this.mutedColor,
    required this.dividerColor,
    required this.activeTrackColor,
    required this.inactiveTrackColor,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    // On is the theme's own colour (owner, 2026-10-20: not one green for
    // all); the track is outlined like the buttons. A dark theme's accent is
    // as dark as its panel (1.0-1.3:1), so on looked like off there: a dark
    // theme's track is its raised tab instead, the colour of a chosen tab.
    final theme = appThemeOf(context);
    final effectiveActiveTrackColor = theme.isLight
        ? activeTrackColor.withValues(alpha: 1)
        : GamePalette.of(theme).tab;
    final effectiveInactiveTrackColor = AppColors.black.withValues(alpha: 0.42);
    // The shared light text colour is a grey-white that reads as a disabled
    // thumb on a light screen; there the thumb is plain white, as on iOS.
    final thumb = theme.isLight ? AppColors.overlayForeground : AppColors.white;
    return Container(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: dividerColor, width: 0.6))
            : null,
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: value ? color : mutedColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 0.5),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: mutedColor),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          CupertinoSwitch(
            activeTrackColor: effectiveActiveTrackColor,
            inactiveTrackColor: effectiveInactiveTrackColor,
            trackOutlineColor: WidgetStatePropertyAll(theme.panelBorder),
            thumbColor: value ? thumb : thumb.withValues(alpha: 0.58),
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
