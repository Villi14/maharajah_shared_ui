import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../model/appearance_model.dart';
import '../../../model/app_themes.dart';

/// The screen theme for [context], rebuilding the caller when it changes.
///
/// Falls back to [defaultAppTheme] when there is no app model above the
/// widget - a widget test that pumps one component on its own.
AppTheme appThemeOf(BuildContext context) {
  try {
    return context.select<AppearanceModel, AppTheme>((model) => model.theme);
  } on ProviderNotFoundException {
    return defaultAppTheme;
  }
}
