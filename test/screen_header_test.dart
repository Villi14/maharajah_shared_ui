import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/screen_header.dart';

import 'helpers/test_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('does not use phone-only title scaling on tablet-width headers', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(size: Size(600, 960)),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: ScreenHeader(title: 'Налаштування', desktop: false),
        ),
      ),
    );

    expect(
      find.ancestor(
        of: find.text('Налаштування'),
        matching: find.byType(FittedBox),
      ),
      findsNothing,
    );
  });

  testWidgets(
    'desktop header keeps back button and standard Docs Settings actions aligned',
    (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(900, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final appModel = await createTestAppModel();
      addTearDown(appModel.dispose);

      await pumpTestHarness(
        tester,
        appModel: appModel,
        home: MediaQuery(
          data: const MediaQueryData(size: Size(900, 700)),
          child: ScreenHeader(title: 'Header', onBack: () {}, desktop: true),
        ),
      );

      final titleFinder = find.text('Header');
      final docsFinder = find.byKey(
        const ValueKey('desktop-top-docs-container'),
      );
      final settingsFinder = find.byKey(
        const ValueKey('desktop-top-settings-container'),
      );

      expect(find.byIcon(CupertinoIcons.back), findsOneWidget);
      expect(docsFinder, findsOneWidget);
      expect(settingsFinder, findsOneWidget);
      expect(tester.getSize(docsFinder).height, 44);
      expect(tester.getSize(settingsFinder).height, 44);

      final titleCenterY = tester.getCenter(titleFinder).dy;
      expect(
        (titleCenterY - tester.getCenter(docsFinder).dy).abs(),
        lessThan(2),
      );
      expect(
        (titleCenterY - tester.getCenter(settingsFinder).dy).abs(),
        lessThan(2),
      );
    },
  );

  testWidgets('mobile header supports two-line titles without FittedBox', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(size: Size(320, 568)),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: ScreenHeader(
            title: 'White wins by resignation',
            desktop: false,
            mobileTitleFontSize: 18,
            mobileTitleMaxLines: 2,
          ),
        ),
      ),
    );

    final title = find.text('White wins by resignation');
    expect(title, findsOneWidget);
    expect(
      find.ancestor(of: title, matching: find.byType(FittedBox)),
      findsNothing,
    );
    final titleWidget = tester.widget<Text>(title);
    expect(titleWidget.maxLines, 2);
    expect(titleWidget.style?.fontSize, 18);
  });

  testWidgets('mobile game-style header supports larger two-line titles', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(size: Size(320, 568)),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: ScreenHeader(
            title: 'Black wins by resignation',
            desktop: false,
            balanceMobileSlots: false,
            mobileRightPadding: 104,
            mobileTitleFontSize: 19,
            mobileTitleMaxLines: 2,
          ),
        ),
      ),
    );

    final title = find.text('Black wins by resignation');
    expect(title, findsOneWidget);
    final titleWidget = tester.widget<Text>(title);
    expect(titleWidget.maxLines, 2);
    expect(titleWidget.style?.fontSize, 19);
  });

  testWidgets('unbalanced mobile header gives title more room', (
    WidgetTester tester,
  ) async {
    Future<double> pumpAndMeasure({required bool balanceMobileSlots}) async {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(320, 568)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: ScreenHeader(
              title: 'White wins by resignation',
              desktop: false,
              trailing: const SizedBox(width: 80, child: Text('Exit')),
              balanceMobileSlots: balanceMobileSlots,
              mobileRightPadding: 104,
              mobileTitleFontSize: 18,
              mobileTitleMaxLines: 2,
            ),
          ),
        ),
      );

      final title = tester.renderObject<RenderParagraph>(
        find.text('White wins by resignation'),
      );
      return title.size.width;
    }

    final balancedWidth = await pumpAndMeasure(balanceMobileSlots: true);
    final unbalancedWidth = await pumpAndMeasure(balanceMobileSlots: false);

    expect(unbalancedWidth, greaterThan(balancedWidth));
  });
}
