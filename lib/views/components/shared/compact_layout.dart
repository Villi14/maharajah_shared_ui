import 'package:flutter/widgets.dart';

import '../../../model/app_constants.dart';

bool isCompactViewport(
  BuildContext context, {
  double maxWidth = 360,
  double maxHeight = 640,
}) {
  final size = MediaQuery.sizeOf(context);
  return size.width <= maxWidth || size.height <= maxHeight;
}

double compactScaleForViewport(BuildContext context) {
  return isCompactViewport(context) ? 0.95 : 1.0;
}

bool isPhoneViewport(BuildContext context) {
  return MediaQuery.sizeOf(context).shortestSide <
      AppConstants.androidTabletLandscapeMinWidth;
}
