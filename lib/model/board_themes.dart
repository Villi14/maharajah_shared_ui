import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import '../shared_assets.dart';

class BoardTheme {
  final String name;
  final Color lightTile;
  final Color darkTile;
  final String? boardImageAsset;
  final Color moveHint;
  final Color checkHint;
  final Color latestMove;
  final Color border;
  final Color notation;

  const BoardTheme({
    required this.name,
    required this.lightTile,
    required this.darkTile,
    this.boardImageAsset,
    required this.moveHint,
    required this.checkHint,
    required this.latestMove,
    required this.border,
    required this.notation,
  });

  bool get usesBoardImage => boardImageAsset != null;

  /// The whole 8x8 board as ONE image. It used to be 64 per-square PNGs, which
  /// meant 64 decodes and 64 asset entries per wooden theme for a texture that
  /// is a single photograph anyway; the seams also had to line up by hand.
  /// [flameBoardImagePath] is the image under `assets/images/` (this package's);
  /// [flutterBoardImagePath] is its full asset key in an app, which Flutter
  /// widgets and Flame (an `Images(prefix: '')`) load.
  String get flameBoardImagePath {
    final asset = boardImageAsset;
    if (asset == null) {
      throw StateError('Board theme $name does not use a board image.');
    }
    return asset;
  }

  String get flutterBoardImagePath =>
      '${sharedAssetPrefix}assets/images/$flameBoardImagePath';
}

const List<BoardTheme> boardThemeList = [
  BoardTheme(
    name: 'Mahogany',
    lightTile: AppColors.mahoganyBoardLightTile,
    darkTile: AppColors.mahoganyBoardDarkTile,
    boardImageAsset: 'boards/mahogany.webp',
    moveHint: AppColors.walnutBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.walnutBoardLatestMove,
    border: AppColors.mahoganyBoardBorder,
    notation: AppColors.walnutBoardNotation,
  ),
  BoardTheme(
    name: 'Wood',
    lightTile: AppColors.woodBoardLightTile,
    darkTile: AppColors.woodBoardDarkTile,
    boardImageAsset: 'boards/wood.webp',
    moveHint: AppColors.walnutBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.walnutBoardLatestMove,
    border: AppColors.woodBoardBorder,
    notation: AppColors.walnutBoardNotation,
  ),
  BoardTheme(
    name: 'Rosewood',
    lightTile: AppColors.rosewoodBoardLightTile,
    darkTile: AppColors.rosewoodBoardDarkTile,
    boardImageAsset: 'boards/rosewood.webp',
    moveHint: AppColors.walnutBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.walnutBoardLatestMove,
    border: AppColors.rosewoodBoardBorder,
    notation: AppColors.walnutBoardNotation,
  ),
  BoardTheme(
    name: 'Classic',
    lightTile: AppColors.classicBoardLightTile,
    darkTile: AppColors.classicBoardDarkTile,
    moveHint: AppColors.classicBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.classicBoardLatestMove,
    border: AppColors.classicBoardBorder,
    notation: AppColors.classicBoardNotation,
  ),
  BoardTheme(
    name: 'Ocean',
    lightTile: AppColors.oceanBoardLightTile,
    darkTile: AppColors.oceanBoardDarkTile,
    moveHint: AppColors.oceanBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.oceanBoardLatestMove,
    border: AppColors.oceanBoardBorder,
    notation: AppColors.oceanBoardNotation,
  ),
  BoardTheme(
    name: 'Emerald',
    lightTile: AppColors.emeraldBoardLightTile,
    darkTile: AppColors.emeraldBoardDarkTile,
    moveHint: AppColors.emeraldBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.emeraldBoardLatestMove,
    border: AppColors.emeraldBoardBorder,
    notation: AppColors.emeraldBoardNotation,
  ),
  BoardTheme(
    name: 'Walnut',
    lightTile: AppColors.walnutBoardLightTile,
    darkTile: AppColors.walnutBoardDarkTile,
    moveHint: AppColors.walnutBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.walnutBoardLatestMove,
    border: AppColors.walnutBoardBorder,
    notation: AppColors.walnutBoardNotation,
  ),
  BoardTheme(
    name: 'Slate',
    lightTile: AppColors.slateBoardLightTile,
    darkTile: AppColors.slateBoardDarkTile,
    moveHint: AppColors.slateBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.slateBoardLatestMove,
    border: AppColors.slateBoardBorder,
    notation: AppColors.slateBoardNotation,
  ),
  BoardTheme(
    name: 'Midnight',
    lightTile: AppColors.midnightBoardLightTile,
    darkTile: AppColors.midnightBoardDarkTile,
    moveHint: AppColors.midnightBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.midnightBoardLatestMove,
    border: AppColors.midnightBoardBorder,
    notation: AppColors.midnightBoardNotation,
  ),
  BoardTheme(
    name: 'Contrast',
    lightTile: AppColors.contrastBoardLightTile,
    darkTile: AppColors.contrastBoardDarkTile,
    moveHint: AppColors.contrastBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.contrastBoardLatestMove,
    border: AppColors.contrastBoardBorder,
    notation: AppColors.contrastBoardNotation,
  ),
  BoardTheme(
    name: 'Coral',
    lightTile: AppColors.coralBoardLightTile,
    darkTile: AppColors.coralBoardDarkTile,
    moveHint: AppColors.coralBoardMoveHint,
    checkHint: AppColors.boardCheckHint,
    latestMove: AppColors.coralBoardLatestMove,
    border: AppColors.coralBoardBorder,
    notation: AppColors.coralBoardNotation,
  ),
];
