import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../model/app_constants.dart';
import '../../../model/appearance_model.dart';
import 'custom_dialog_shell.dart';
import 'rounded_button.dart';

class CustomAlertDialogAction<T> {
  const CustomAlertDialogAction({
    required this.label,
    this.value,
    this.textColor,
  });

  final String label;
  final T? value;

  /// Null draws the label in the theme's foreground.
  final Color? textColor;
}

Future<T?> showCustomAlertDialog<T>({
  required BuildContext context,
  required String title,
  String? message,
  required List<CustomAlertDialogAction<T>> actions,
  bool barrierDismissible = true,
}) {
  return showCustomGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    child: Builder(
      builder: (dialogContext) {
        final theme = dialogContext.read<AppearanceModel>().theme;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: AppConstants.dialogTitleFontSize,
                fontFamily: 'Montserrat',
                color: theme.foreground,
              ),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: AppConstants.sectionGapM),
              Text(
                message,
                style: TextStyle(
                  fontSize: AppConstants.dialogBodyFontSize,
                  fontFamily: 'Montserrat',
                  color: theme.foregroundMuted,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: AppConstants.sectionGapM),
            for (var index = 0; index < actions.length; index++) ...[
              RoundedButton(
                actions[index].label,
                backgroundColor: theme.panelBackground,
                borderColor: theme.panelBorder,
                textColor: actions[index].textColor ?? theme.foreground,
                menuHeight: true,
                fontSize: AppConstants.dialogButtonFontSize,
                onPressed: () =>
                    Navigator.pop(dialogContext, actions[index].value),
              ),
              if (index != actions.length - 1)
                const SizedBox(height: AppConstants.sectionGapM),
            ],
          ],
        );
      },
    ),
  );
}
