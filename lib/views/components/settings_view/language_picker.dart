import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:provider/provider.dart';

import '../../../l10n/shared_localizations.dart';
import '../../../model/app_constants.dart';
import '../../../model/app_languages.dart';
import '../../../model/appearance_model.dart';
import '../../../model/game_palette.dart';
import '../shared/custom_dialog_shell.dart';
import '../shared/rounded_button.dart';

/// The language row in Settings → Options.
///
/// The app follows the device locale by default; this row exists for the
/// player whose phone is set to a language the app does not speak, or who
/// simply prefers to read chess terms in another one.
class LanguagePicker extends StatelessWidget {
  const LanguagePicker({this.showDivider = true, super.key});

  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final l10n = SharedLocalizations.of(context);
    final theme = context.select((AppearanceModel model) => model.theme);
    final languageCode = context.select(
      (AppearanceModel model) => model.languageCode,
    );
    final selectedName =
        appLanguageEndonym(languageCode) ?? l10n.languageSystemDefault;

    return Container(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: theme.panelBorder, width: 0.6))
            : null,
      ),
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(vertical: 6),
        minimumSize: Size.zero,
        onPressed: () => _pickLanguage(context),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.language,
                    style: TextStyle(
                      fontSize: 14,
                      color: theme.foreground,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 0.5),
                  Text(
                    selectedName,
                    style: TextStyle(fontSize: 12, color: theme.mutedText),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Icon(CupertinoIcons.chevron_down, size: 16, color: theme.mutedText),
          ],
        ),
      ),
    );
  }

  Future<void> _pickLanguage(BuildContext context) async {
    final appModel = context.read<AppearanceModel>();

    final picked = await showCustomGeneralDialog<String>(
      context: context,
      child: _LanguageDialog(current: appModel.languageCode),
    );

    if (picked == null) return;
    await appModel.setLanguageCode(picked);
  }
}

/// The app's own dialog rather than the system action sheet: the title, the
/// languages as dialog buttons with the current one raised like a chosen tab,
/// and Cancel. Twelve entries do not fit a short phone, so the list scrolls
/// between the title and Cancel and opens on the current language.
class _LanguageDialog extends StatefulWidget {
  const _LanguageDialog({required this.current});

  final String current;

  @override
  State<_LanguageDialog> createState() => _LanguageDialogState();
}

class _LanguageDialogState extends State<_LanguageDialog> {
  final _scrollController = ScrollController();
  final _buttonKeys = List.generate(
    appLanguages.length + 1,
    (_) => GlobalKey(),
  );
  final _columnKey = GlobalKey();

  /// Below the last button, for its drop shadow.
  static const double _shadowRoom = 6;

  /// Null until the buttons are measured; the list is hidden until then.
  double? _listHeight;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fitList());
  }

  /// The list shows only whole buttons: a list that ends halfway through one
  /// reads as a button cut off (owner, 2026-10-28), and the scrollbar tells it
  /// goes on. The buttons are measured, not assumed equal, because a long name
  /// wraps to two lines on a narrow phone. The window, at most 55% of the
  /// screen, is placed with the current language near its middle.
  void _fitList() {
    if (!mounted || !_scrollController.hasClients) return;
    final boxes = [
      for (final key in _buttonKeys)
        key.currentContext!.findRenderObject()! as RenderBox,
    ];
    // In the list's own coordinates: the dialog is still scaling in.
    final column = _columnKey.currentContext!.findRenderObject()!;
    final tops = [
      for (final box in boxes)
        box.localToGlobal(Offset.zero, ancestor: column).dy,
    ];
    final bottoms = [
      for (var i = 0; i < boxes.length; i++) tops[i] + boxes[i].size.height,
    ];
    final room = MediaQuery.sizeOf(context).height * 0.55 - _shadowRoom;

    // The last button that fits in a window starting at [first].
    int lastFitting(int first) {
      var last = first;
      while (last + 1 < boxes.length &&
          bottoms[last + 1] - tops[first] <= room) {
        last++;
      }
      return last;
    }

    final current = widget.current.isEmpty
        ? 0
        : appLanguages.indexWhere((l) => l.code == widget.current) + 1;
    final shown = lastFitting(0) + 1;
    var first = (current - (shown - 1) ~/ 2).clamp(0, boxes.length - 1);
    var last = lastFitting(first);
    // Near the end of the list, start earlier rather than leave room empty.
    while (first > 0 && bottoms[last] - tops[first - 1] <= room) {
      first--;
    }
    last = lastFitting(first);

    setState(() => _listHeight = bottoms[last] - tops[first] + _shadowRoom);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollController.hasClients) {
        _scrollController.jumpTo(tops[first]);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = SharedLocalizations.of(context);
    final theme = context.read<AppearanceModel>().theme;
    final palette = GamePalette.of(theme);
    final entries = [
      (value: '', label: l10n.languageSystemDefault),
      for (final language in appLanguages)
        (value: language.code, label: language.endonym),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.language,
          style: TextStyle(
            fontSize: AppConstants.dialogTitleFontSize,
            fontFamily: 'Montserrat',
            color: theme.foreground,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppConstants.sectionGapM),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: _listHeight ?? MediaQuery.sizeOf(context).height * 0.55,
          ),
          child: Opacity(
            opacity: _listHeight == null ? 0 : 1,
            child: CupertinoScrollbar(
              controller: _scrollController,
              thumbVisibility: true,
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.only(bottom: _shadowRoom),
                child: Column(
                  key: _columnKey,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var index = 0; index < entries.length; index++) ...[
                      _LanguageButton(
                        key: _buttonKeys[index],
                        label: entries[index].label,
                        value: entries[index].value,
                        faceColor: entries[index].value == widget.current
                            ? palette.tab
                            : null,
                      ),
                      if (index != entries.length - 1)
                        const SizedBox(height: AppConstants.sectionGapS),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppConstants.sectionGapM),
        RoundedButton(
          l10n.cancel,
          backgroundColor: theme.panelBackground,
          borderColor: theme.panelBorder,
          textColor: theme.foreground,
          menuHeight: true,
          fontSize: AppConstants.dialogButtonFontSize,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}

class _LanguageButton extends StatelessWidget {
  const _LanguageButton({
    required this.label,
    required this.value,
    required this.faceColor,
    super.key,
  });

  final String label;
  final String value;

  /// The raised tab's colour for the current language, null for the others.
  final Color? faceColor;

  @override
  Widget build(BuildContext context) {
    final theme = context.read<AppearanceModel>().theme;
    // The dialog is laid out by the app's own locale, but the entries name
    // languages in their own scripts, so each label reads left-to-right or
    // right-to-left on its own terms regardless of the current one.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: RoundedButton(
        label,
        backgroundColor: theme.panelBackground,
        borderColor: theme.panelBorder,
        textColor: theme.foreground,
        faceColor: faceColor,
        menuHeight: true,
        fontSize: AppConstants.dialogButtonFontSize,
        onPressed: () => Navigator.pop(context, value),
      ),
    );
  }
}
