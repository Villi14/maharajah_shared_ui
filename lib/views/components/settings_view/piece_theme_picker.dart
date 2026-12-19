import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:provider/provider.dart';

import '../../../l10n/shared_localizations.dart';
import '../../../model/app_constants.dart';
import '../../../model/appearance_model.dart';
import '../../../model/piece_themes.dart';
import '../../../shared_ui_host.dart';

class PieceThemePicker extends StatefulWidget {
  const PieceThemePicker({super.key});

  @override
  State<PieceThemePicker> createState() => _PieceThemePickerState();
}

class _PieceThemePickerState extends State<PieceThemePicker> {
  late FixedExtentScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    final appModel = Provider.of<AppearanceModel>(context, listen: false);
    _scrollController = FixedExtentScrollController(
      initialItem: appModel.pieceThemeIndex,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Selector<AppearanceModel, int>(
      selector: (_, model) => model.pieceThemeIndex,
      builder: (context, pieceThemeIndex, child) {
        final appModel = context.read<AppearanceModel>();
        final theme = context.select((AppearanceModel model) => model.theme);
        if (_scrollController.hasClients &&
            _scrollController.selectedItem != pieceThemeIndex) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_scrollController.hasClients &&
                _scrollController.selectedItem != pieceThemeIndex) {
              _scrollController.jumpToItem(pieceThemeIndex);
            }
          });
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(AppConstants.buttonRadius),
              ),
              child: Container(
                height: AppConstants.pickerPanelHeight,
                decoration: BoxDecoration(
                  color: theme.panelBackground,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(AppConstants.buttonRadius),
                  ),
                  border: Border.all(
                    color: theme.panelBorder,
                    width: AppConstants.adaptivePanelBorderWidth(context),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: _scrollController,
                        selectionOverlay:
                            CupertinoPickerDefaultSelectionOverlay(
                              background: theme.accentMuted,
                            ),
                        itemExtent: AppConstants.pickerItemExtent,
                        onSelectedItemChanged: appModel.setPieceTheme,
                        children: pieceThemes
                            .map(
                              (theme) => Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.all(
                                  AppConstants.sectionGapS,
                                ),
                                child: Text(switch (theme) {
                                  'Classic' => SharedLocalizations.of(
                                    context,
                                  ).classic,
                                  _ => theme,
                                }, style: const TextStyle(fontSize: 16)),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    SizedBox(
                      height: AppConstants.pickerPanelHeight,
                      width: AppConstants.piecePreviewWidth,
                      child: SharedUiHost.of(context).boardPreview(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
