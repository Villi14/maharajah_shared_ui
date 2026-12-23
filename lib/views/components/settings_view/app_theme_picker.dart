import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:provider/provider.dart';

import '../../../l10n/shared_localizations.dart';
import '../../../model/app_constants.dart';
import '../../../model/appearance_model.dart';
import '../../../model/app_themes.dart';
import '../../../shared_ui_host.dart';
import 'picker_selection.dart';

class AppThemePicker extends StatefulWidget {
  const AppThemePicker({super.key});

  @override
  State<AppThemePicker> createState() => _AppThemePickerState();
}

class _AppThemePickerState extends State<AppThemePicker> {
  late FixedExtentScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    final appModel = Provider.of<AppearanceModel>(context, listen: false);
    _scrollController = FixedExtentScrollController(
      initialItem: appModel.themeIndex,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppearanceModel>(
      builder: (context, appModel, child) {
        final themeIndex = appModel.themeIndex;
        final theme = appModel.theme;
        if (_scrollController.hasClients &&
            _scrollController.selectedItem != themeIndex) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_scrollController.hasClients &&
                _scrollController.selectedItem != themeIndex) {
              _scrollController.jumpToItem(themeIndex);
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
                      child: PickerSelection(
                        theme: theme,
                        wheel: CupertinoPicker(
                          scrollController: _scrollController,
                          selectionOverlay: null,
                          itemExtent: AppConstants.pickerItemExtent,
                          onSelectedItemChanged: appModel.setTheme,
                          children: themeList.indexed
                              .map(
                                ((int, AppTheme) row) => Container(
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.all(
                                    AppConstants.sectionGapS,
                                  ),
                                  child: Text(
                                    _localizedThemeName(
                                      SharedLocalizations.of(context),
                                      row.$2.name,
                                    ),
                                    style: PickerSelection.rowStyle(
                                      theme,
                                      selected: row.$1 == themeIndex,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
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

  String _localizedThemeName(SharedLocalizations l10n, String? themeName) {
    switch (themeName) {
      case 'Sky':
        return l10n.sky;
      case 'Walnut':
        return l10n.walnut;
      case 'Cream':
        return l10n.cream;
      case 'Ocean':
        return l10n.ocean;
      case 'Emerald':
        return l10n.emerald;
      case 'Mint':
        return l10n.mint;
      case 'Slate':
        return l10n.slate;
      case 'Mist':
        return l10n.mist;
      case 'Midnight':
        return l10n.midnight;
      case 'Lavender':
        return l10n.lavender;
      case 'Contrast':
        return l10n.contrast;
      case 'Paper':
        return l10n.paper;
      default:
        return themeName ?? '';
    }
  }
}
