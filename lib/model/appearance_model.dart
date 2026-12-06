import 'package:flutter/foundation.dart';

import 'app_themes.dart';
import 'board_themes.dart';

/// What the shared widgets read from an app's model: the app theme, the board
/// theme and the language. Each app's `AppModel` implements it and is
/// provided under this type as well
/// (`ChangeNotifierProvider<AppearanceModel>.value`).
abstract interface class AppearanceModel implements ChangeNotifier {
  AppTheme get theme;
  int get themeIndex;
  void setTheme(int index);

  BoardTheme get boardTheme;
  int get boardThemeIndex;
  void setBoardTheme(int index);

  String get languageCode;
  Future<void> setLanguageCode(String code);
}
