import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/views/components/shared/screen_header.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('ScreenHeader scales height with textScaleFactor', (
    tester,
  ) async {
    const title = 'Settings Screen Title';

    // Normal scale
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ScreenHeader(title: title, desktop: true)),
      ),
    );

    final normalHeader = tester.widget<SizedBox>(find.byType(SizedBox).first);
    final normalHeight = normalHeader.height!;
    expect(
      normalHeight,
      greaterThanOrEqualTo(AppConstants.desktopBoardHeaderHeight),
    );

    // Large scale (2.0)
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2.0)),
          child: child!,
        ),
        home: const Scaffold(body: ScreenHeader(title: title, desktop: true)),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    final largeHeader = tester.widget<SizedBox>(find.byType(SizedBox).first);
    final largeHeight = largeHeader.height!;

    // Height should have increased significantly
    expect(largeHeight, greaterThan(normalHeight));

    // Verify title is still visible and not throwing overflow
    expect(find.text(title), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Reset button is visible in large scale without being cut off', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2.0)),
          child: child!,
        ),
        home: Scaffold(
          body: ScreenHeader(
            title: 'Test',
            desktop: true,
            showDocs: false,
            showSettings: false,
            trailing: Container(
              height: 20,
              width: 100,
              color: Colors.red,
              child: const Text('RESET BUTTON'),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(find.text('RESET BUTTON'), findsOneWidget);
    // Ensure no overflow
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile header actions hug the leading edge in RTL', (
    tester,
  ) async {
    const trailingKey = Key('rtl-trailing');
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: ScreenHeader(
              title: 'RTL',
              desktop: false,
              balanceMobileSlots: false,
              mobileRightPadding: 148,
              trailing: SizedBox(key: trailingKey, width: 100, height: 24),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // RTL puts the action slot on the physical left, so the actions must sit
    // in that corner instead of floating 48px inside it.
    final actions = tester.getRect(find.byKey(trailingKey));
    expect(actions.left, lessThan(1.0));
    expect(tester.takeException(), isNull);
  });
}
