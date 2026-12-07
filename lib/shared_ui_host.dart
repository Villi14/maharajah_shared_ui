import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

/// What the shared widgets take from the app they are in: its Settings and
/// Docs pages (the desktop header's buttons) and the board preview the theme
/// pickers show. Provided above the app (`Provider<SharedUiHost>.value`).
class SharedUiHost {
  const SharedUiHost({
    required this.settingsPage,
    required this.docsPage,
    required this.boardPreview,
  });

  final WidgetBuilder settingsPage;
  final WidgetBuilder docsPage;
  final WidgetBuilder boardPreview;

  static SharedUiHost of(BuildContext context) =>
      Provider.of<SharedUiHost>(context, listen: false);
}
