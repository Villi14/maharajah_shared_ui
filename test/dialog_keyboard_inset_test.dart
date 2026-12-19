import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/views/components/shared/custom_dialog_shell.dart';

import 'helpers/test_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const screenHeight = 1200.0;
  const keyboardHeight = 620.0;
  const fieldKey = Key('dialog-field');

  /// A dialog roughly the shape of "Play from Position": title, description,
  /// input, buttons — tall enough that a centred layout puts the input under
  /// an open keyboard.
  Widget buildDialogBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 60, child: Text('Play from Position')),
        const SizedBox(height: 120),
        const SizedBox(
          key: fieldKey,
          height: 90,
          child: CupertinoTextField(autofocus: true),
        ),
        const SizedBox(height: 40),
        Container(height: 56, color: const Color(0xFF202020)),
        const SizedBox(height: 16),
        Container(height: 56, color: const Color(0xFF202020)),
      ],
    );
  }

  Future<TestAppearanceModel> pumpDialog(
    WidgetTester tester, {
    required double keyboardInset,
  }) async {
    tester.view.physicalSize = const Size(900, screenHeight);
    tester.view.devicePixelRatio = 1.0;
    tester.view.viewInsets = FakeViewPadding(bottom: keyboardInset);
    addTearDown(tester.view.reset);

    final appModel = await createTestAppModel();
    addTearDown(appModel.dispose);

    await tester.pumpWidget(
      buildTestHarness(
        appModel: appModel,
        locale: const Locale('en'),
        home: Builder(
          builder: (context) => CupertinoButton(
            onPressed: () => showCustomGeneralDialog<void>(
              context: context,
              child: buildDialogBody(),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return appModel;
  }

  testWidgets('a dialog keeps its text field clear of the on-screen keyboard', (
    tester,
  ) async {
    await pumpDialog(tester, keyboardInset: keyboardHeight);

    // Everything below this line is hidden behind the keyboard.
    const keyboardTop = screenHeight - keyboardHeight;
    expect(
      tester.getBottomLeft(find.byKey(fieldKey)).dy,
      lessThanOrEqualTo(keyboardTop),
    );
    // The dialog itself must stay fully on screen, not be pushed off the top.
    expect(tester.getTopLeft(find.byType(CustomDialogShell)).dy, isNonNegative);
  });

  testWidgets('a dialog stays centred when no keyboard is up', (tester) async {
    await pumpDialog(tester, keyboardInset: 0);

    final fieldCentre = tester.getCenter(find.byKey(fieldKey)).dy;
    // Without a keyboard the layout is unchanged: the field sits around the
    // middle of the screen rather than being pinned to the top.
    expect(fieldCentre, greaterThan(screenHeight * 0.25));
    expect(fieldCentre, lessThan(screenHeight * 0.75));
  });
}
