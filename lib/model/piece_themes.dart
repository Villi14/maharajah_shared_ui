import '../shared_assets.dart';

/// The piece sets, in the order the picker lists them.
const List<String> pieceThemes = [
  'Classic Gradient',
  'Classic',
  'Noto Gradient',
  'Noto',
];

const String defaultPieceTheme = 'Classic Gradient';

/// The pieces every set draws, each in white and black.
const List<String> themedPieces = [
  'king',
  'queen',
  'rook',
  'bishop',
  'knight',
  'pawn',
  'archbishop',
  'chancellor',
  'amazon',
];

/// The folder of a set: "Classic Gradient" is in `classic_gradient`.
String formatPieceTheme(String themeString) {
  return themeString.toLowerCase().replaceAll(' ', '_');
}

/// The full asset key, in an app, of [piece] (one of [themedPieces]) in the set
/// [pieceTheme]. Flame loads it with an `AssetsCache(prefix: '')`.
String pieceThemeAssetPath(
  String pieceTheme,
  String piece, {
  required bool white,
}) {
  return '${sharedAssetPrefix}assets/images/pieces/'
      '${formatPieceTheme(pieceTheme)}/${piece}_${white ? 'white' : 'black'}.svg';
}
