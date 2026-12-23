import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/board_themes.dart';

void main() {
  test(
    'image board themes follow color themes and point at one board asset',
    () {
      final mahoganyTheme = boardThemeList[0];
      final woodTheme = boardThemeList[1];

      expect(woodTheme.name, 'Wood');
      expect(woodTheme.usesBoardImage, isTrue);
      expect(woodTheme.flameBoardImagePath, 'boards/wood.webp');
      expect(
        woodTheme.flutterBoardImagePath,
        'packages/maharajah_shared_ui/assets/images/boards/wood.webp',
      );
      expect(woodTheme.lightTile, AppColors.woodBoardLightTile);
      expect(woodTheme.darkTile, AppColors.woodBoardDarkTile);

      expect(mahoganyTheme.name, 'Mahogany');
      expect(mahoganyTheme.usesBoardImage, isTrue);
      expect(mahoganyTheme.flameBoardImagePath, 'boards/mahogany.webp');
      expect(
        mahoganyTheme.flutterBoardImagePath,
        'packages/maharajah_shared_ui/assets/images/boards/mahogany.webp',
      );

      // The colour-only themes must keep working without an image.
      final classicTheme = boardThemeList.firstWhere(
        (theme) => theme.name == 'Classic',
      );
      expect(classicTheme.usesBoardImage, isFalse);
      expect(() => classicTheme.flameBoardImagePath, throwsStateError);
    },
  );

  test('light and dark tiles of every board stand apart', () {
    for (final theme in boardThemeList) {
      final light = theme.lightTile.computeLuminance() + 0.05;
      final dark = theme.darkTile.computeLuminance() + 0.05;
      expect(
        light / dark,
        greaterThanOrEqualTo(2.5),
        reason: '${theme.name}: the tiles run together.',
      );
    }
  });
}
