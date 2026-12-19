import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/l10n/shared_localizations.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/model/appearance_model.dart';
import 'package:maharajah_shared_ui/model/board_themes.dart';
import 'package:maharajah_shared_ui/model/piece_themes.dart';
import 'package:maharajah_shared_ui/shared_ui_host.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:provider/provider.dart';

/// An app's model as far as the shared widgets see it: theme, board theme,
/// piece set and language, held in memory.
class TestAppearanceModel extends ChangeNotifier implements AppearanceModel {
  TestAppearanceModel({
    String? themeName,
    String boardThemeName = 'Mahogany',
    this.languageCode = '',
  }) : themeIndex = _indexOf(themeList.map((t) => t.name), themeName),
       boardThemeIndex = _indexOf(
         boardThemeList.map((t) => t.name),
         boardThemeName,
       );

  static int _indexOf(Iterable<String> names, String? name) {
    final i = names.toList().indexOf(name ?? '');
    return i >= 0 ? i : 0;
  }

  @override
  int themeIndex;
  @override
  int boardThemeIndex;
  @override
  int pieceThemeIndex = 0;
  @override
  String languageCode;

  @override
  AppTheme get theme => themeList[themeIndex];
  @override
  BoardTheme get boardTheme => boardThemeList[boardThemeIndex];

  @override
  void setTheme(int index) {
    themeIndex = index;
    notifyListeners();
  }

  @override
  void setBoardTheme(int index) {
    boardThemeIndex = index;
    notifyListeners();
  }

  @override
  String get pieceTheme => pieceThemes[pieceThemeIndex];

  @override
  void setPieceTheme(int index) {
    pieceThemeIndex = index;
    notifyListeners();
  }

  @override
  Future<void> setLanguageCode(String code) async {
    languageCode = code;
    notifyListeners();
  }
}

/// A model as the apps' test harnesses make one: [sharedPrefs] may name the
/// `themeName`, `boardThemeName` and `languageCode`.
Future<TestAppearanceModel> createTestAppModel({
  Map<String, Object> sharedPrefs = const <String, Object>{},
}) async {
  return TestAppearanceModel(
    themeName: sharedPrefs['themeName'] as String?,
    boardThemeName: sharedPrefs['boardThemeName'] as String? ?? 'Mahogany',
    languageCode: sharedPrefs['languageCode'] as String? ?? '',
  );
}

/// The pages an app hands the shared widgets: empty ones here.
final testSharedUiHost = SharedUiHost(
  settingsPage: (context) =>
      const CupertinoPageScaffold(child: Text('Settings')),
  docsPage: (context) => const CupertinoPageScaffold(child: Text('Docs')),
  boardPreview: (context) => const SizedBox.expand(),
);

Widget buildTestHarness({
  required TestAppearanceModel appModel,
  required Widget home,
  Locale? locale,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<AppearanceModel>.value(value: appModel),
      Provider<SharedUiHost>.value(value: testSharedUiHost),
    ],
    child: CupertinoApp(
      locale: locale,
      localizationsDelegates: const [
        SharedLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: SharedLocalizations.supportedLocales,
      home: home,
    ),
  );
}

Future<void> pumpTestHarness(
  WidgetTester tester, {
  required TestAppearanceModel appModel,
  required Widget home,
  Locale? locale,
}) async {
  await tester.pumpWidget(
    buildTestHarness(appModel: appModel, home: home, locale: locale),
  );
  await tester.pumpAndSettle();
}
