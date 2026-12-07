import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../logic/platform_support.dart';
import '../../../model/app_colors.dart';
import '../../../model/app_constants.dart';
import '../../../model/appearance_model.dart';
import '../../../model/app_themes.dart';
import 'background_pattern.dart';

class CustomDialogShell extends StatelessWidget {
  final Widget child;
  final double? maxWidth;

  const CustomDialogShell({super.key, required this.child, this.maxWidth});

  @override
  Widget build(BuildContext context) {
    final effectiveMaxWidth = maxWidth ?? dialogMaxWidthFor(context);

    // The dialog is centred in what is left of the screen once the on-screen
    // keyboard is up, instead of behind it — a dialog with a text field (paste
    // a game, name a save) otherwise has its field hidden under the keyboard.
    // The scroll view is the fallback for the case where even the reduced space
    // is too short for the dialog: it stays reachable rather than overflowing.
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;

    return Selector<AppearanceModel, AppTheme>(
      selector: (_, model) => model.theme,
      builder: (context, theme, _) => AnimatedPadding(
        duration: AppConstants.dialogTransitionDuration,
        curve: Curves.easeOut,
        padding: EdgeInsets.only(bottom: keyboardInset),
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              // Keeps the dialog centred while it fits, and only then scrolls.
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: Material(
                  color: AppColors.transparent,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: effectiveMaxWidth),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.dialogPaddingHorizontal,
                      vertical: AppConstants.dialogPaddingVertical,
                    ),
                    decoration: BoxDecoration(
                      color: BackgroundPattern.dialogColor(theme),
                      image: BackgroundPattern.dialogImage(theme),
                      borderRadius: BorderRadius.circular(
                        AppConstants.dialogRadius,
                      ),
                      border: Border.all(color: AppColors.dialogBorder),
                      boxShadow: [
                        BoxShadow(
                          color: theme.dialogShadow,
                          blurRadius: AppConstants.dialogShadowBlur,
                          spreadRadius: AppConstants.dialogShadowSpread,
                          offset: const Offset(
                            0,
                            AppConstants.dialogShadowOffsetY,
                          ),
                        ),
                      ],
                    ),
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<T?> showCustomGeneralDialog<T>({
  required BuildContext context,
  required Widget child,
  double? maxWidth,
  bool barrierDismissible = true,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierColor: AppColors.dialogBarrier,
    barrierDismissible: barrierDismissible,
    barrierLabel: '',
    transitionDuration: AppConstants.dialogTransitionDuration,
    pageBuilder: (dialogContext, _, _) {
      return CustomDialogShell(maxWidth: maxWidth, child: child);
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return Transform.scale(
        scale:
            AppConstants.dialogScaleBase +
            AppConstants.dialogScaleDelta * anim1.value,
        child: FadeTransition(opacity: anim1, child: child),
      );
    },
  );
}
