import 'package:flutter/widgets.dart';

import '../../../model/board_themes.dart';

/// One square cut out of the board theme's single full-board image.
///
/// The wooden themes ship as one 8x8 picture, so a widget that lays the board
/// out square by square can no longer point an `Image.asset` at a per-tile
/// file. Blowing the image up to eight tiles wide and aligning it brings the
/// wanted square into view; the clip hides the other 63. All 64 tiles share
/// one decoded image out of the Flutter image cache, so this costs a single
/// decode rather than 64.
class BoardTileImage extends StatelessWidget {
  const BoardTileImage({super.key, required this.theme, required this.tileNo});

  final BoardTheme theme;
  final int tileNo;

  @override
  Widget build(BuildContext context) {
    final col = tileNo % 8;
    final row = tileNo ~/ 8;
    return ClipRect(
      child: FractionallySizedBox(
        widthFactor: 8,
        heightFactor: 8,
        // An oversized child is offset by ((1 + a) / 2) * (parent - child), so
        // a = 2 * index / 7 - 1 lands square `index` exactly on this tile.
        alignment: Alignment((col / 3.5) - 1, (row / 3.5) - 1),
        child: Image.asset(theme.flutterBoardImagePath, fit: BoxFit.fill),
      ),
    );
  }
}
