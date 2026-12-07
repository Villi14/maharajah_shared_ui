import 'package:flutter/widgets.dart';

import '../../../model/board_themes.dart';
import '../shared/board_tile_image.dart';

/// Mahogany board theme used across Learn Maharajah diagrams.
final BoardTheme onboardingBoardTheme = boardThemeList.firstWhere(
  (theme) => theme.name == 'Mahogany',
);

const double onboardingDiagramBoardSize = 300;
const double onboardingDiagramRowGap = 20;
const double onboardingDiagramDesktopMaxWidth = 720;
const double onboardingDiagramCastlingBoardWidth = 976;

int onboardingBoardTileNo(int row, int col) => (row * 8) + col;

bool onboardingBoardTileIsLight(int row, int col) => (row + col).isEven;

Color onboardingBoardTileColor(int row, int col) {
  return onboardingBoardTileIsLight(row, col)
      ? onboardingBoardTheme.lightTile
      : onboardingBoardTheme.darkTile;
}

class OnboardingBoardTile extends StatelessWidget {
  final int row;
  final int col;
  final Widget? overlay;

  const OnboardingBoardTile({
    super.key,
    required this.row,
    required this.col,
    this.overlay,
  });

  @override
  Widget build(BuildContext context) {
    final tileNo = onboardingBoardTileNo(row, col);
    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: onboardingBoardTileColor(row, col)),
        if (onboardingBoardTheme.usesBoardImage)
          BoardTileImage(theme: onboardingBoardTheme, tileNo: tileNo),
        ?overlay,
      ],
    );
  }
}

class OnboardingBoardGrid extends StatelessWidget {
  final Widget? Function(int row, int col)? tileOverlay;

  const OnboardingBoardGrid({super.key, this.tileOverlay});

  @override
  Widget build(BuildContext context) {
    // Every diagram lays its pieces over this grid with a physical `left`
    // offset, and a chess board is not a language: an RTL locale must not
    // mirror the files, or the pieces and highlights land on other squares.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: List.generate(8, (row) {
          return Expanded(
            child: Row(
              children: List.generate(8, (col) {
                final overlay = tileOverlay?.call(row, col);
                return Expanded(
                  child: OnboardingBoardTile(
                    row: row,
                    col: col,
                    overlay: overlay,
                  ),
                );
              }),
            ),
          );
        }),
      ),
    );
  }
}
