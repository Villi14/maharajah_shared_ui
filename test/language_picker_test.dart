import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/game_palette.dart';
import 'package:maharajah_shared_ui/views/components/settings_view/language_picker.dart';
import 'package:maharajah_shared_ui/views/components/shared/custom_dialog_shell.dart';
import 'package:maharajah_shared_ui/views/components/shared/rounded_button.dart';

import 'helpers/test_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The language list was the one system action sheet in the app; it opens in
  // the app's own dialog shell now, with the current language raised.
  testWidgets(
    'opens the app dialog, raises the current language, saves the pick',
    (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final appModel = await createTestAppModel();
      addTearDown(appModel.dispose);

      await pumpTestHarness(
        tester,
        appModel: appModel,
        home: const CupertinoPageScaffold(
          child: Center(child: LanguagePicker()),
        ),
      );

      // After the harness, which starts from default preferences.
      await appModel.setLanguageCode('fr');
      await tester.pump();
      await tester.tap(find.byType(LanguagePicker));
      await tester.pumpAndSettle();

      expect(find.byType(CupertinoActionSheet), findsNothing);
      expect(find.byType(CustomDialogShell), findsOneWidget);
      expect(tester.takeException(), isNull);

      final palette = GamePalette.of(appModel.theme);
      final french = tester.widget<RoundedButton>(
        find.widgetWithText(RoundedButton, 'Français'),
      );
      expect(french.faceColor, palette.tab);
      // The current language is scrolled into view on a short phone.
      expect(find.text('Français').hitTestable(), findsOneWidget);

      await tester.ensureVisible(find.text('Українська'));
      await tester.pumpAndSettle();
      final ukrainian = tester.widget<RoundedButton>(
        find.widgetWithText(RoundedButton, 'Українська'),
      );
      expect(ukrainian.faceColor, isNull);
      await tester.tap(find.text('Українська'));
      await tester.pumpAndSettle();

      expect(appModel.languageCode, 'uk');
      expect(find.byType(CustomDialogShell), findsNothing);
    },
  );

  for (final size in const [
    Size(320, 568),
    Size(375, 667),
    Size(390, 844),
    Size(412, 915),
    Size(1280, 800),
    Size(1024, 700),
  ]) {
    for (final code in const ['', 'fr', 'ar']) {
      testWidgets('no language button is cut by the list edge at $size, '
          'current "$code"', (WidgetTester tester) async {
        // The view, not the surface: the dialog sizes its list by MediaQuery.
        tester.view.devicePixelRatio = 3;
        tester.view.physicalSize = size * 3;
        addTearDown(tester.view.reset);

        final appModel = await createTestAppModel();
        addTearDown(appModel.dispose);

        await pumpTestHarness(
          tester,
          appModel: appModel,
          home: const CupertinoPageScaffold(
            child: Center(child: LanguagePicker()),
          ),
        );
        // The top of the list, its middle and its end.
        await appModel.setLanguageCode(code);
        await tester.pump();
        await tester.tap(find.byType(LanguagePicker));
        await tester.pumpAndSettle();

        // The language list, not the dialog shell's own scroll view.
        final listFinder = find.descendant(
          of: find.byType(CupertinoScrollbar),
          matching: find.byType(Scrollable),
        );
        final list = tester.getRect(listFinder);
        final cut = <String>[];
        for (final element
            in find
                .descendant(
                  of: listFinder,
                  matching: find.byType(RoundedButton),
                )
                .evaluate()) {
          final button = tester.getRect(find.byWidget(element.widget));
          final overlaps =
              button.bottom > list.top + 0.5 && button.top < list.bottom - 0.5;
          final inside =
              button.top >= list.top - 0.5 &&
              button.bottom <= list.bottom + 0.5;
          if (overlaps && !inside) {
            cut.add((element.widget as RoundedButton).label);
          }
        }
        expect(cut, isEmpty);
      });
    }
  }
}
