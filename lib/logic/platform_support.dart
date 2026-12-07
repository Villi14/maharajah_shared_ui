// Copied from Maharajah_ui lib/logic/platform_support.dart (the layout helpers only;
// Akhara has no native engine of its own).

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../model/app_constants.dart';

bool isDesktopPlatform() {
  if (kIsWeb) {
    return false;
  }

  return switch (defaultTargetPlatform) {
    TargetPlatform.macOS ||
    TargetPlatform.windows ||
    TargetPlatform.linux => true,
    _ => false,
  };
}

bool useWideLayout(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  final longestSide = size.longestSide;
  final shortestSide = size.shortestSide;
  final androidTabletLandscape =
      defaultTargetPlatform == TargetPlatform.android &&
      size.width > size.height &&
      size.width >= AppConstants.androidTabletLandscapeMinWidth;
  // Tall phones (e.g. Pro Max) exceed [wideLayoutMinWidth] on the *long*
  // edge in portrait; shortest side is still phone-class.
  final narrowPhoneShortest =
      shortestSide < AppConstants.androidTabletLandscapeMinWidth;
  final wide =
      isDesktopPlatform() ||
      androidTabletLandscape ||
      (!narrowPhoneShortest &&
          longestSide >= AppConstants.wideLayoutMinWidth) ||
      shortestSide >= AppConstants.wideLayoutMinShortestSide;
  return wide;
}

/// Max width for a centered dialog.
///
/// iPad / tablets / desktop (wide layout) always use a fixed
/// [AppConstants.dialogMaxWidthDesktop]. Phones fill the screen width minus a
/// small horizontal margin so the dialog never touches the screen edges.
double dialogMaxWidthFor(BuildContext context) {
  if (useWideLayout(context)) {
    return AppConstants.dialogMaxWidthDesktop;
  }
  final width = MediaQuery.sizeOf(context).width;
  return width - AppConstants.dialogPhoneHorizontalMargin;
}
