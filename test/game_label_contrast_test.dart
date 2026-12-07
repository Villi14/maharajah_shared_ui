import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_segmented_control.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

import 'helpers/test_harness.dart';

/// Labels on a game face read in every theme (owner, 2026-10-20: white on the
/// light themes' faces and on the gold Play button was too faint — 2.6:1).
void main() {
  Color labelColor(WidgetTester tester, String text) {
    final rich = tester.widget<RichText>(
      find.descendant(of: find.text(text), matching: find.byType(RichText)),
    );
    return rich.text.style!.color!;
  }

  for (final theme in themeList) {
    testWidgets('${theme.name}: button and tab labels clear 4.5:1', (
      tester,
    ) async {
      final appModel = await createTestAppModel(
        sharedPrefs: {'themeName': theme.name},
      );
      addTearDown(appModel.dispose);
      await pumpTestHarness(
        tester,
        appModel: appModel,
        home: CupertinoPageScaffold(
          child: Column(
            children: [
              RoundedButton('Plain', onPressed: () {}),
              RoundedButton(
                'Gold',
                onPressed: () {},
                faceColor: GamePalette.gold,
              ),
              GameSegmentedControl<int>(
                groupValue: 0,
                onValueChanged: (_) {},
                children: const {0: Text('Picked'), 1: Text('Other')},
              ),
            ],
          ),
        ),
      );
      expect(appModel.theme.name, theme.name);
      if (!theme.isLight) {
        // A dark theme's tab keeps the white lettering of its screen.
        expect(labelColor(tester, 'Picked'), const Color(0xFFFFFFFF));
      }

      final palette = GamePalette.of(theme);
      final surfaces = {
        'Plain': palette.face,
        'Gold': GamePalette.gold,
        'Picked': palette.tab,
        'Other': palette.well,
      };
      for (final entry in surfaces.entries) {
        final ratio = GamePalette.contrast(
          labelColor(tester, entry.key),
          entry.value,
        );
        expect(
          ratio,
          greaterThanOrEqualTo(GamePalette.minLabelContrast),
          reason: '${entry.key} label at ${ratio.toStringAsFixed(2)}:1',
        );
      }
    });
  }

  test('labelOn reads on any face colour', () {
    for (var h = 0.0; h < 360; h += 15) {
      for (var s = 0.0; s <= 1.0; s += 0.1) {
        for (var l = 0.0; l <= 1.0; l += 0.04) {
          final face = HSLColor.fromAHSL(1, h, s, l).toColor();
          expect(
            GamePalette.contrast(GamePalette.labelOn(face), face),
            greaterThanOrEqualTo(GamePalette.minLabelContrast),
            reason: 'face $face',
          );
        }
      }
    }
  });
}
