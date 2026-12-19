import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/piece_themes.dart';
import 'package:maharajah_shared_ui/views/components/settings_view/piece_theme_picker.dart';

import 'helpers/test_harness.dart';

void main() {
  testWidgets('lists the sets, saves the pick, follows the model', (
    WidgetTester tester,
  ) async {
    final appModel = await createTestAppModel();
    addTearDown(appModel.dispose);
    await pumpTestHarness(
      tester,
      appModel: appModel,
      home: const CupertinoPageScaffold(
        child: Center(child: PieceThemePicker()),
      ),
    );
    expect(find.text(defaultPieceTheme), findsOneWidget);

    final wheel = tester
        .widget<CupertinoPicker>(find.byType(CupertinoPicker))
        .scrollController!;
    wheel.jumpToItem(2);
    await tester.pumpAndSettle();
    expect(appModel.pieceTheme, 'Noto Gradient');

    // a reset in the app turns the wheel back
    appModel.setPieceTheme(0);
    await tester.pumpAndSettle();
    expect(wheel.selectedItem, 0);
  });
}
