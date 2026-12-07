import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/notification_banner.dart';

import 'helpers/test_harness.dart';

/// WCAG relative contrast between two opaque colours.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

/// The status banner and the toasts kept their deep ochre on the light
/// themes, where it lay on the pale wash like a stain. A light theme now
/// gets a honey banner lettered in deep brown.
void main() {
  final lightThemes = themeList.where((theme) => theme.isLight);
  final darkThemes = themeList.where((theme) => !theme.isLight);

  test('light themes get the honey banner, dark ones keep the ochre', () {
    for (final theme in lightThemes) {
      expect(
        NotificationBannerColors.of(theme).gradient,
        AppColors.notificationBannerLightGradient,
        reason: theme.name,
      );
    }
    for (final theme in darkThemes) {
      expect(
        NotificationBannerColors.of(theme).gradient,
        AppColors.notificationBannerGradient,
        reason: theme.name,
      );
    }
  });

  test('the light banner is readable across its whole sheen', () {
    final colors = NotificationBannerColors.of(lightThemes.first);
    const white = Color(0xFFFFFFFF);
    final surfaces = [
      ...colors.gradient.colors,
      for (final stop in colors.toastGradient.colors)
        Color.alphaBlend(stop, white),
      Color.alphaBlend(colors.background.withValues(alpha: 0.9), white),
    ];
    for (final surface in surfaces) {
      for (final text in [colors.title, colors.body, colors.highlight]) {
        expect(
          _contrast(text, surface),
          greaterThanOrEqualTo(4.5),
          reason: '$text on $surface',
        );
      }
      expect(
        _contrast(colors.icon, surface),
        greaterThanOrEqualTo(3.0),
        reason: 'icon on $surface',
      );
    }
  });

  testWidgets('the banner letters a caller\'s body in its own colour', (
    tester,
  ) async {
    final appModel = await createTestAppModel(
      sharedPrefs: {'themeName': lightThemes.first.name},
    );
    addTearDown(appModel.dispose);

    await pumpTestHarness(
      tester,
      appModel: appModel,
      home: const Center(
        child: NotificationBanner(
          leading: NotificationBannerIcon(destructive: false),
          title: 'Title',
          body: Text('Body', style: TextStyle(fontSize: 12)),
        ),
      ),
    );

    final body = tester.widget<RichText>(
      find.descendant(of: find.text('Body'), matching: find.byType(RichText)),
    );
    expect(body.text.style?.color, AppColors.notificationBannerLightBody);
  });
}
