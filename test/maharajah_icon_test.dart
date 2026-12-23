import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/shared_assets.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_icons.dart';

/// The icon is the Classic set's Maharajah. Its path stayed the app's own when
/// the sets moved into this package (0.4.0), so an app showed nothing there.
/// Inside this package both paths load, so the key itself is checked.
void main() {
  testWidgets('the Maharajah icon is loaded by the key an app bundles it '
      'under', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: AppIcons.maharajah(color: const Color(0xFFFFFFFF)),
      ),
    );
    final picture = tester.widget<SvgPicture>(find.byType(SvgPicture));
    final loader = picture.bytesLoader as SvgAssetLoader;
    expect(loader.assetName, startsWith(sharedAssetPrefix));
  });
}
