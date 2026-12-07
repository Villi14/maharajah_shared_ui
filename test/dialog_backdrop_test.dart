import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/shared_assets.dart';
import 'package:maharajah_shared_ui/views/components/shared/background_pattern.dart';
import 'package:maharajah_shared_ui/views/components/shared/custom_dialog_shell.dart';

import 'helpers/test_harness.dart';

/// Every dialog's face is the owner's mottled stencil (2026-10-28), tinted
/// per theme like the screen wash, instead of the theme's flat gradient.
void main() {
  test('the stencil ships with the package', () {
    final key = BackgroundPattern.dialogAsset;
    expect(key, startsWith(sharedAssetPrefix));
    expect(File(key.substring(sharedAssetPrefix.length)).existsSync(), isTrue);
  });

  test('each theme tints it its own way', () {
    final fills = {
      for (final theme in themeList) BackgroundPattern.dialogColor(theme),
    };
    expect(fills, hasLength(themeList.length));
  });

  testWidgets('the dialog shell paints the stencil, not the gradient', (
    tester,
  ) async {
    final model = await createTestAppModel();
    addTearDown(model.dispose);
    model.setTheme(themeList.indexWhere((theme) => theme.name == 'Walnut'));
    await pumpTestHarness(
      tester,
      appModel: model,
      home: const CustomDialogShell(child: Text('Hello')),
    );

    final face = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(CustomDialogShell),
            matching: find.byType(Container),
          ),
        )
        .map((container) => container.decoration)
        .whereType<BoxDecoration>()
        .singleWhere((decoration) => decoration.image != null);
    expect(face.gradient, isNull);
    expect(
      (face.image!.image as AssetImage).assetName,
      BackgroundPattern.dialogAsset,
    );
    expect(face.image!.colorFilter, isNotNull);
    expect(face.color, BackgroundPattern.dialogColor(model.theme));
  });
}
