import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';
import 'package:maharajah_shared_ui/views/components/shared/menu_button.dart';
import 'package:maharajah_shared_ui/views/components/shared/screen_header.dart';

import 'helpers/test_harness.dart';

/// Screen buttons, Docs and Settings grow together with a desktop window
/// (owner, 2026-12-18), whatever the app's text scale.
void main() {
  Future<(double, double)> heights(
    WidgetTester tester,
    Size size,
    double textScale,
  ) async {
    tester.view.physicalSize = size * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      buildTestHarness(
        appModel: await createTestAppModel(),
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: Column(
              children: [
                const ScreenHeader(title: 'Title', desktop: true),
                MenuButton(
                  'Play',
                  onPressed: () {},
                  leading: AppIcons.styledGames(size: 28, iconSize: 18),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    return (
      tester.getSize(find.byType(MenuButton)).height,
      tester
          .getSize(find.byKey(const ValueKey('desktop-top-docs-container')))
          .height,
    );
  }

  for (final (size, scale) in [
    (const Size(1024, 768), 1.0),
    (const Size(1280, 900), 900 / 768),
    (const Size(1920, 1080), maxDesktopButtonScale),
    (const Size(2560, 1440), maxDesktopButtonScale),
  ]) {
    for (final textScale in [1.2, 1.875]) {
      testWidgets('at ${size.width.toInt()} px, text x$textScale', (
        tester,
      ) async {
        final (menu, docs) = await heights(tester, size, textScale);
        expect(menu, closeTo(45.6 * scale, 0.05));
        expect(docs, closeTo(44 * scale, 0.05));
      }, variant: const TargetPlatformVariant({TargetPlatform.macOS}));
    }
  }

  testWidgets('a tablet keeps the menu height', (tester) async {
    final (menu, _) = await heights(tester, const Size(1366, 1024), 1);
    expect(menu, closeTo(45.6, 0.05));
  }, variant: const TargetPlatformVariant({TargetPlatform.iOS}));
}
