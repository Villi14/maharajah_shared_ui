import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';

/// A saved game's row holds Share, Rename and Delete side by side; each coin
/// has its own colour (owner, 2026-10-20: Share and Rename were both blue).
void main() {
  testWidgets('a saved game\'s row coins are three different colours', (
    tester,
  ) async {
    await tester.pumpWidget(
      CupertinoApp(
        home: Row(
          children: [
            AppIcons.styledShareGame(size: 34, iconSize: 18),
            AppIcons.styledSavedGameEdit(),
            AppIcons.styledSavedGameDelete(),
          ],
        ),
      ),
    );

    final coins = tester
        .widgetList<DecoratedBox>(find.byType(DecoratedBox))
        .map((box) => box.decoration)
        .whereType<BoxDecoration>()
        .map((decoration) => decoration.gradient)
        .whereType<RadialGradient>()
        .map((gradient) => gradient.colors[1])
        .toList();
    expect(coins, hasLength(3));
    expect(coins.toSet(), hasLength(3));
  });
}
