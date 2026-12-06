import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../model/app_constants.dart';
import 'app_theme_of.dart';
import 'compact_layout.dart';
import 'notification_banner.dart';

/// Brief, self-dismissing banner over [context]'s widget — the app's "done"
/// feedback for actions that have nothing else to show (a copy to the
/// clipboard). On a phone it spans the screen; on a wider layout it is sized
/// and placed against the widget it was raised from, so it reads as belonging
/// to that control rather than to the window.
void showStatusOverlay(BuildContext context, String message) {
  final overlay = Overlay.of(context);
  final overlayBox = overlay.context.findRenderObject() as RenderBox?;
  final targetBox = context.findRenderObject() as RenderBox?;
  if (overlayBox == null || targetBox == null) {
    return;
  }

  final phone = isPhoneViewport(context);
  final targetTopLeft = targetBox.localToGlobal(
    Offset.zero,
    ancestor: overlayBox,
  );

  final double overlayWidth;
  final double overlayLeft;
  final double overlayTop;

  if (phone) {
    overlayWidth = overlayBox.size.width;
    overlayLeft = 0;
    overlayTop = targetTopLeft.dy;
  } else {
    overlayWidth = targetBox.size.width;
    overlayLeft = targetTopLeft.dx;
    overlayTop = math.max(
      AppConstants.sectionGapM,
      targetTopLeft.dy - AppConstants.buttonHeight,
    );
  }

  _insertStatusEntry(
    overlay,
    message,
    top: overlayTop,
    left: overlayLeft,
    width: overlayWidth,
  );
}

/// The same banner for news that belongs to no control (a failed autosave):
/// raised on the app navigator's [overlay], across the top of the window,
/// below the status bar.
void showAppStatusOverlay(OverlayState overlay, String message) {
  final overlayBox = overlay.context.findRenderObject() as RenderBox?;
  if (overlayBox == null || !overlayBox.hasSize) return;
  final topInset = MediaQuery.maybeViewPaddingOf(overlay.context)?.top ?? 0;
  _insertStatusEntry(
    overlay,
    message,
    top: topInset + AppConstants.sectionGapM,
    left: 0,
    width: overlayBox.size.width,
  );
}

void _insertStatusEntry(
  OverlayState overlay,
  String message, {
  required double top,
  required double left,
  required double width,
}) {
  final overlayEntry = OverlayEntry(
    builder: (context) {
      final colors = NotificationBannerColors.of(appThemeOf(context));
      return Positioned(
        top: top,
        left: left,
        width: width,
        child: Center(
          child: Container(
            padding: AppConstants.overlayPadding,
            decoration: BoxDecoration(
              gradient: colors.toastGradient,
              borderRadius: BorderRadius.circular(AppConstants.overlayRadius),
            ),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.body,
                fontFamily: 'Montserrat',
                fontSize: AppConstants.overlayFontSize,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ),
      );
    },
  );
  overlay.insert(overlayEntry);
  Future.delayed(AppConstants.overlayDuration, () {
    if (overlayEntry.mounted) {
      overlayEntry.remove();
    }
  });
}
