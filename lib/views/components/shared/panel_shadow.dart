import 'package:flutter/widgets.dart';

import '../../../model/app_colors.dart';
import '../../../model/app_themes.dart';
import '../../../model/game_palette.dart';

/// How far a panel's lip shows below the panel's box. It takes no layout room,
/// so whatever stands under a panel looks this much closer than its box says.
const double panelLipHeight = 4;

/// The soft drop shadow every panel, card and button casts on the screen
/// wash - the resting shadow of a RoundedButton - so a panel sits at the same
/// height as the buttons beside it. A panel nested inside another panel
/// casts none: the outer one already lifts it.
///
/// The game look (2026-10-19) adds a hard dark band under the panel: its lip,
/// the thickness a game panel shows.
const List<BoxShadow> panelShadows = [
  BoxShadow(
    color: AppColors.panelLip,
    blurRadius: 0,
    offset: Offset(0, panelLipHeight),
  ),
  BoxShadow(
    color: AppColors.panelDropShadow,
    blurRadius: 7,
    offset: Offset(0, 5),
  ),
];

/// [panelShadows] for a panel of [theme]. A light theme's lip is a shade of
/// its own hue: black over a pale wash came out a cold grey, most of all on
/// Cream.
List<BoxShadow> panelShadowsOf(AppTheme theme) => theme.isLight
    ? [
        BoxShadow(
          color: GamePalette.of(theme).lip.withValues(alpha: 0.7),
          offset: const Offset(0, panelLipHeight),
        ),
        panelShadows.last,
      ]
    : panelShadows;

/// How far past its edges a panel's shadow reaches before it has faded out:
/// the blur of a hovered RoundedButton, the largest shadow a panel casts, all
/// round, shifted 3px down by its offset.
const EdgeInsets panelShadowRoom = EdgeInsets.fromLTRB(10, 7, 10, 13);

/// A scroll view clips its content at its own edges, and a panel lying
/// against one of them has its shadow cut off there in a hard straight line.
/// ShadowRoom moves that clip out by [room] into the margin around the
/// scroll view, so the shadows fade out while the layout stays exactly where
/// it was. Its child must be a scroll view built with `clipBehavior:
/// Clip.none`; content scrolled past an edge still disappears, [room] later.
class ShadowRoom extends StatelessWidget {
  const ShadowRoom({
    super.key,
    this.room = panelShadowRoom,
    required this.child,
  });

  final EdgeInsets room;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRect(clipper: _RoomClipper(room), child: child);
  }
}

class _RoomClipper extends CustomClipper<Rect> {
  const _RoomClipper(this.room);

  final EdgeInsets room;

  @override
  Rect getClip(Size size) => room.inflateRect(Offset.zero & size);

  @override
  Rect getApproximateClipRect(Size size) => getClip(size);

  @override
  bool shouldReclip(_RoomClipper oldClipper) => oldClipper.room != room;
}
