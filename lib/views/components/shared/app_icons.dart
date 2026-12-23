import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../model/game_palette.dart';
import '../../../model/piece_themes.dart';
import 'app_theme_of.dart';

class AppIcons {
  AppIcons._();

  static Widget classic({required Color color, double size = 22}) {
    return SvgPicture.string(
      _classicIcon
          .replaceAll('color_main', _toHtmlColor(color.withValues(alpha: 0.7)))
          .replaceAll(
            'color_muted',
            _toHtmlColor(color.withValues(alpha: 0.3)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget maharajah({required Color color, double size = 22}) {
    return SvgPicture.asset(
      pieceThemeAssetPath('Classic', 'amazon', white: true),
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }

  static Widget network({required Color color, double size = 22}) {
    return SvgPicture.string(
      _networkIcon
          .replaceAll('color_main', _toHtmlColor(color))
          .replaceAll(
            'color_mid',
            _toHtmlColor(color.withValues(alpha: color.a * 0.7)),
          )
          .replaceAll(
            'color_muted',
            _toHtmlColor(color.withValues(alpha: color.a * 0.5)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget styledClassic({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: classic(
        color: const Color(0xFFC8AF6E).withValues(alpha: 0.8),
        size: iconSize,
      ),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget styledMaharajah({double size = 30, double iconSize = 22}) {
    return _styledWrapper(
      child: maharajah(
        color: const Color(0xFF78AAF0).withValues(alpha: 0.8),
        size: iconSize,
      ),
      bgColor: GamePalette.coinAmethyst,
      size: size,
    );
  }

  static Widget styledNetwork({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: network(
        color: const Color(0xFF64D2A0).withValues(alpha: 0.8),
        size: iconSize,
      ),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget styledOnline({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: network(color: const Color(0xFF409CFF), size: iconSize),
      bgColor: GamePalette.coinTeal,
      size: size,
    );
  }

  static Widget styledSettings({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: settings(
        color: const Color(0xFFB4B4DC).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinAmethyst,
      size: size,
    );
  }

  static Widget styledDocs({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: docs(
        color: const Color(0xFF64D2B4).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinSlate,
      size: size,
    );
  }

  static Widget styledExit({
    double size = 30,
    double iconSize = 18,
    Color? bgColor,
  }) {
    return _styledWrapper(
      child: exit(
        color: const Color(0xFFDC6E5A).withValues(alpha: 0.9),
        mutedColor: const Color(0xFFDC6E5A).withValues(alpha: 0.3),
        fillColor: const Color(0xFFDC6450).withValues(alpha: 0.1),
        size: iconSize,
      ),
      bgColor: bgColor ?? GamePalette.coinGarnet,
      size: size,
    );
  }

  /// The live page's Pause / Resume: the playback bar's amber hold and green go.
  static Widget styledPause({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: pause(color: const Color(0xFFF0C27A), size: iconSize),
      bgColor: GamePalette.coinOrange,
      size: size,
    );
  }

  static Widget styledResume({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: play(color: const Color(0xFF8FE3BC), size: iconSize),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget styledSavedGames({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: savedGames(
        color: const Color(0xFFC8AA64).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinTeal,
      size: size,
    );
  }

  static Widget styledAbout({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: about(
        color: const Color(0xFF78B4FF).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinSapphire,
      size: size,
    );
  }

  static Widget styledWebsite({double size = 34, double iconSize = 20}) {
    return _styledWrapper(
      child: website(
        color: const Color(0xFF64C8A0).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget styledPrivacy({double size = 34, double iconSize = 20}) {
    return _styledWrapper(
      child: privacy(
        color: const Color(0xFF78B4FF).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinSapphire,
      size: size,
    );
  }

  static Widget styledNotices({double size = 34, double iconSize = 20}) {
    return _styledWrapper(
      child: notices(
        color: const Color(0xFFA0D278).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinTeal,
      size: size,
    );
  }

  static Widget styledSupport({double size = 34, double iconSize = 20}) {
    return _styledWrapper(
      child: support(
        color: const Color(0xFFD2A046).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinRose,
      size: size,
    );
  }

  /// A gold star on the one coin About had left over.
  static Widget styledRate({double size = 34, double iconSize = 20}) {
    return _styledWrapper(
      child: rate(
        color: const Color(0xFFE6BE5A).withValues(alpha: 0.92),
        size: iconSize,
      ),
      bgColor: GamePalette.coinAmethyst,
      size: size,
    );
  }

  static Widget styledContributors({double size = 34, double iconSize = 20}) {
    return _styledWrapper(
      child: contributors(
        color: const Color(0xFFBE8CE6).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinIndigo,
      size: size,
    );
  }

  static Widget styledGames({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: games(
        color: const Color(0xFFB48C50).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinSapphire,
      size: size,
    );
  }

  /// The review's blunder sign, for the puzzles made of the player's own
  /// mistakes.
  static Widget styledMistakes({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: Text(
        '??',
        textDirection: TextDirection.ltr,
        // The coin is a fixed size, like the SVG glyphs: a desktop window's
        // text scale would push the two marks out of it.
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.w800,
          fontSize: iconSize * 0.8,
          height: 1,
          color: const Color(0xFFF07070).withValues(alpha: 0.9),
        ),
      ),
      bgColor: GamePalette.coinGarnet,
      size: size,
    );
  }

  static Widget styledWinRate({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: winRate(
        color: const Color(0xFF64DC96).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget styledReset({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: reset(
        color: const Color(0xFFB4C8FF).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinAmethyst,
      size: size,
    );
  }

  static Widget styledClear({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: clear(
        color: const Color(0xFFDC6464).withValues(alpha: 0.85),
        size: iconSize,
      ),
      bgColor: GamePalette.coinGarnet,
      size: size,
    );
  }

  static Widget styledLockIn({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: lockIn(
        color: const Color(0xFF64DC96).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget styledCopy({double size = 34, double iconSize = 18}) {
    return _styledWrapper(
      child: Icon(
        Icons.content_copy_rounded,
        color: const Color(0xFF8AB8FF).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinSapphire,
      size: size,
    );
  }

  static Widget styledPaste({double size = 34, double iconSize = 18}) {
    return _styledWrapper(
      child: Icon(
        Icons.content_paste_rounded,
        color: const Color(0xFF8AB8FF).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinSapphire,
      size: size,
    );
  }

  static Widget styledHost({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: monitor(
        color: const Color(0xFFFFDC82).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget styledGuest({double size = 30, double iconSize = 18}) {
    return _styledWrapper(
      child: phone(
        color: const Color(0xFF8AB8FF).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinSapphire,
      size: size,
    );
  }

  static Widget openFolder({
    required Color stroke,
    required Color fill,
    required Color strokeSoft,
    double size = 24,
  }) {
    return SvgPicture.string(
      _openFolderIcon
          .replaceAll('color_fill', _toHtmlColor(fill))
          .replaceAll('color_stroke', _toHtmlColor(stroke))
          .replaceAll('color_stroke_soft', _toHtmlColor(strokeSoft)),
      width: size,
      height: size,
    );
  }

  static Widget setupPresetAdd({
    required Color stroke,
    required Color plus,
    double size = 24,
  }) {
    return SvgPicture.string(
      _setupPresetAddIcon
          .replaceAll('color_ring', _toHtmlColor(stroke))
          .replaceAll('color_plus', _toHtmlColor(plus)),
      width: size,
      height: size,
    );
  }

  static Widget shareGame({
    required Color stroke,
    required Color link,
    double size = 24,
    double strokeScale = 1,
  }) {
    return SvgPicture.string(
      _thickenStrokes(_shareGameIcon, strokeScale)
          .replaceAll('color_main', _toHtmlColor(stroke))
          .replaceAll('color_link', _toHtmlColor(link)),
      width: size,
      height: size,
    );
  }

  static Widget styledOpenFolder({double size = 36, double iconSize = 22}) {
    return _styledWrapper(
      child: openFolder(
        stroke: const Color(0xFFD2AA46).withValues(alpha: 0.85),
        fill: const Color(0xFFC8A03C).withValues(alpha: 0.12),
        strokeSoft: const Color(0xFFD2AA46).withValues(alpha: 0.5),
        size: iconSize,
      ),
      bgColor: GamePalette.coinTeal,
      size: size,
    );
  }

  static Widget styledSetupPresetAdd({double size = 36, double iconSize = 22}) {
    return _styledWrapper(
      child: setupPresetAdd(
        stroke: const Color(0xFF64D296).withValues(alpha: 0.5),
        plus: const Color(0xFF64D296).withValues(alpha: 0.95),
        size: iconSize,
      ),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget styledShareGame({double size = 36, double iconSize = 22}) {
    return _styledWrapper(
      child: shareGame(
        stroke: const Color(0xFF8CBEFF).withValues(alpha: 0.7),
        link: const Color(0xFF8CBEFF).withValues(alpha: 0.9),
        size: iconSize,
      ),
      bgColor: GamePalette.coinSapphire,
      size: size,
    );
  }

  static Widget savedGameEdit({double size = 22}) {
    const gold = Color(0xFFFFC846);
    return SvgPicture.string(
      _savedGameEditIcon
          .replaceAll('color_fill', _toHtmlColor(gold.withValues(alpha: 0.15)))
          .replaceAll(
            'color_fill_soft',
            _toHtmlColor(gold.withValues(alpha: 0.2)),
          )
          .replaceAll('color_main', _toHtmlColor(gold.withValues(alpha: 0.9)))
          .replaceAll(
            'color_divider',
            _toHtmlColor(gold.withValues(alpha: 0.45)),
          )
          .replaceAll(
            'color_ground',
            _toHtmlColor(gold.withValues(alpha: 0.4)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget savedGameDelete({double size = 22}) {
    const red = Color(0xFFDC6E5A);
    return SvgPicture.string(
      _savedGameDeleteIcon
          .replaceAll('color_fill', _toHtmlColor(red.withValues(alpha: 0.12)))
          .replaceAll('color_main', _toHtmlColor(red.withValues(alpha: 0.9)))
          .replaceAll('color_handle', _toHtmlColor(red.withValues(alpha: 0.7)))
          .replaceAll(
            'color_divider',
            _toHtmlColor(red.withValues(alpha: 0.55)),
          )
          .replaceAll('color_ground', _toHtmlColor(red.withValues(alpha: 0.4))),
      width: size,
      height: size,
    );
  }

  /// Orange: beside Share's sapphire in a saved game's row a blue pencil
  /// read as the same button.
  static Widget styledSavedGameEdit({double size = 34, double iconSize = 18}) {
    return _styledWrapper(
      child: savedGameEdit(size: iconSize),
      bgColor: GamePalette.coinOrange,
      size: size,
    );
  }

  static Widget styledSavedGameDelete({
    double size = 34,
    double iconSize = 18,
  }) {
    return _styledWrapper(
      child: savedGameDelete(size: iconSize),
      bgColor: GamePalette.coinGarnet,
      size: size,
    );
  }

  static Widget styledEditorErase({double size = 36, double iconSize = 22}) {
    return _styledWrapper(
      child: SvgPicture.string(
        _editorEraseIcon
            .replaceAll(
              'color_body',
              _toHtmlColor(const Color(0xFFDC6464).withValues(alpha: 0.9)),
            )
            .replaceAll(
              'color_fill',
              _toHtmlColor(const Color(0xFFDC6464).withValues(alpha: 0.15)),
            )
            .replaceAll(
              'color_tip',
              _toHtmlColor(const Color(0xFFDC6464).withValues(alpha: 0.3)),
            )
            .replaceAll(
              'color_divider',
              _toHtmlColor(const Color(0xFFDC6464).withValues(alpha: 0.5)),
            )
            .replaceAll(
              'color_ground',
              _toHtmlColor(const Color(0xFFDC6464).withValues(alpha: 0.5)),
            )
            .replaceAll(
              'color_trail',
              _toHtmlColor(const Color(0xFFDC6464).withValues(alpha: 0.25)),
            ),
        width: iconSize,
        height: iconSize,
      ),
      bgColor: GamePalette.coinGarnet,
      size: size,
    );
  }

  static Widget styledEditorContinue({double size = 36, double iconSize = 22}) {
    return _styledWrapper(
      child: SvgPicture.string(
        _editorContinueIcon
            .replaceAll(
              'color_arc',
              _toHtmlColor(const Color(0xFF78BEFF).withValues(alpha: 0.35)),
            )
            .replaceAll(
              'color_play',
              _toHtmlColor(const Color(0xFF78BEFF).withValues(alpha: 0.9)),
            )
            .replaceAll(
              'color_play_fill',
              _toHtmlColor(const Color(0xFF78BEFF).withValues(alpha: 0.2)),
            )
            .replaceAll(
              'color_tick',
              _toHtmlColor(const Color(0xFF78BEFF).withValues(alpha: 0.6)),
            ),
        width: iconSize,
        height: iconSize,
      ),
      bgColor: GamePalette.coinSapphire,
      size: size,
    );
  }

  static Widget styledEditorStart({double size = 36, double iconSize = 22}) {
    return _styledWrapper(
      child: SvgPicture.string(
        _editorStartIcon
            .replaceAll(
              'color_glow',
              _toHtmlColor(const Color(0xFF64DC96).withValues(alpha: 0.25)),
            )
            .replaceAll(
              'color_ring',
              _toHtmlColor(const Color(0xFF64DC96).withValues(alpha: 0.55)),
            )
            .replaceAll(
              'color_play',
              _toHtmlColor(const Color(0xFF64DC96).withValues(alpha: 0.95)),
            )
            .replaceAll(
              'color_play_fill',
              _toHtmlColor(const Color(0xFF64DC96).withValues(alpha: 0.25)),
            ),
        width: iconSize,
        height: iconSize,
      ),
      bgColor: GamePalette.coinEmerald,
      size: size,
    );
  }

  static Widget monitor({required Color color, double size = 22}) {
    return SvgPicture.string(
      _monitorIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget phone({required Color color, double size = 22}) {
    return SvgPicture.string(
      _phoneIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget wait({required Color color, double size = 22}) {
    return SvgPicture.string(
      _waitIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget check({required Color color, double size = 22}) {
    return SvgPicture.string(
      _checkIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget lock({required Color color, double size = 22}) {
    return SvgPicture.string(
      _lockIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget search({required Color color, double size = 22}) {
    return SvgPicture.string(
      _searchIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget settings({
    required Color color,
    double size = 28,
    double strokeScale = 1,
  }) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-settings'),
      child: SvgPicture.string(
        _thickenStrokes(
          _settingsIcon,
          strokeScale,
        ).replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget docs({
    required Color color,
    double size = 28,
    double strokeScale = 1,
  }) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-docs'),
      child: SvgPicture.string(
        _thickenStrokes(_docsIcon, strokeScale)
            .replaceAll('color_main', _toHtmlColor(color))
            .replaceAll(
              'color_muted',
              _toHtmlColor(color.withValues(alpha: color.a * 0.72)),
            )
            .replaceAll(
              'color_fill',
              _toHtmlColor(color.withValues(alpha: color.a * 0.24)),
            ),
        width: size,
        height: size,
      ),
    );
  }

  static Widget exit({
    required Color color,
    required Color mutedColor,
    required Color fillColor,
    double size = 28,
    double strokeScale = 1,
  }) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-exit'),
      child: SvgPicture.string(
        _thickenStrokes(_exitIcon, strokeScale)
            .replaceAll('color_main', _toHtmlColor(color))
            .replaceAll('color_muted', _toHtmlColor(mutedColor))
            .replaceAll('color_fill', _toHtmlColor(fillColor)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget savedGames({required Color color, double size = 28}) {
    return SvgPicture.string(
      _savedGamesIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget about({required Color color, double size = 28}) {
    return SvgPicture.string(
      _aboutIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget website({required Color color, double size = 28}) {
    return SvgPicture.string(
      _websiteIcon
          .replaceAll('color_main', _toHtmlColor(color))
          .replaceAll(
            'color_muted',
            _toHtmlColor(color.withValues(alpha: color.a * 0.82)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget privacy({required Color color, double size = 28}) {
    return SvgPicture.string(
      _privacyIcon
          .replaceAll('color_main', _toHtmlColor(color))
          .replaceAll(
            'color_muted',
            _toHtmlColor(color.withValues(alpha: color.a * 0.82)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget notices({required Color color, double size = 28}) {
    return SvgPicture.string(
      _noticesIcon
          .replaceAll('color_main', _toHtmlColor(color))
          .replaceAll(
            'color_muted',
            _toHtmlColor(color.withValues(alpha: color.a * 0.82)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget support({required Color color, double size = 28}) {
    return SvgPicture.string(
      _supportIcon
          .replaceAll('color_main', _toHtmlColor(color))
          .replaceAll(
            'color_muted',
            _toHtmlColor(color.withValues(alpha: color.a * 0.56)),
          )
          .replaceAll(
            'color_soft',
            _toHtmlColor(color.withValues(alpha: color.a * 0.44)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget rate({required Color color, double size = 28}) {
    return SvgPicture.string(
      _rateIcon
          .replaceAll('color_main', _toHtmlColor(color))
          .replaceAll(
            'color_muted',
            _toHtmlColor(color.withValues(alpha: color.a * 0.35)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget contributors({required Color color, double size = 28}) {
    return SvgPicture.string(
      _contributorsIcon
          .replaceAll('color_main', _toHtmlColor(color))
          .replaceAll(
            'color_muted',
            _toHtmlColor(color.withValues(alpha: color.a * 0.7)),
          ),
      width: size,
      height: size,
    );
  }

  static Widget games({required Color color, double size = 28}) {
    return SvgPicture.string(
      _gamesIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget winRate({required Color color, double size = 28}) {
    return SvgPicture.string(
      _winRateIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget reset({
    required Color color,
    double size = 28,
    double strokeScale = 1,
  }) {
    return SvgPicture.string(
      _thickenStrokes(
        _resetIcon,
        strokeScale,
      ).replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget clear({
    required Color color,
    double size = 28,
    double strokeScale = 1,
  }) {
    return SvgPicture.string(
      _thickenStrokes(
        _clearIcon,
        strokeScale,
      ).replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget lockIn({required Color color, double size = 28}) {
    return SvgPicture.string(
      _lockInIcon.replaceAll('color_main', _toHtmlColor(color)),
      width: size,
      height: size,
    );
  }

  static Widget navFirst({required Color color, double size = 24}) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-nav-first'),
      child: SvgPicture.string(
        _navFirstIcon.replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget navPrevious({required Color color, double size = 24}) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-nav-prev'),
      child: SvgPicture.string(
        _navPreviousIcon.replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget hint({required Color color, double size = 24}) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-hint'),
      child: SvgPicture.string(
        _hintIcon.replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget threat({required Color color, double size = 24}) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-threat'),
      child: SvgPicture.string(
        _threatIcon.replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget navNext({required Color color, double size = 24}) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-nav-next'),
      child: SvgPicture.string(
        _navNextIcon.replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget navLast({required Color color, double size = 24}) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-nav-last'),
      child: SvgPicture.string(
        _navLastIcon.replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget pause({required Color color, double size = 24}) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-pause'),
      child: SvgPicture.string(
        _pauseIcon.replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget play({required Color color, double size = 24}) {
    return KeyedSubtree(
      key: const ValueKey('app-icon-play'),
      child: SvgPicture.string(
        _playIcon.replaceAll('color_main', _toHtmlColor(color)),
        width: size,
        height: size,
      ),
    );
  }

  static Widget _styledWrapper({
    required Widget child,
    required Color bgColor,
    required double size,
  }) {
    return _StyledIconBadge(bgColor: bgColor, size: size, child: child);
  }

  /// The phone header draws these glyphs bare, at about 20pt from a 36-unit
  /// viewBox, so a 1.4 stroke lands on well under a physical pixel and the
  /// icon greys out. Scaling the stroke widths keeps the drawing and gives it
  /// back its weight; the per-shape opacities, which are there to layer a
  /// glyph seen large, are pulled halfway to solid at the same time.
  static String _thickenStrokes(String svg, double factor) {
    if (factor == 1) {
      return svg;
    }
    return svg
        .replaceAllMapped(
          RegExp(r'stroke-width="([0-9.]+)"'),
          (match) =>
              'stroke-width="${(double.parse(match[1]!) * factor).toStringAsFixed(2)}"',
        )
        .replaceAllMapped(
          RegExp(r'(stroke|fill)-opacity="([0-9.]+)"'),
          (match) =>
              '${match[1]}-opacity="'
              '${(double.parse(match[2]!) + (1 - double.parse(match[2]!)) * 0.5).toStringAsFixed(2)}"',
        );
  }

  static String _toHtmlColor(Color color) {
    final red = (color.r * 255).round().clamp(0, 255);
    final green = (color.g * 255).round().clamp(0, 255);
    final blue = (color.b * 255).round().clamp(0, 255);
    return 'rgba($red, $green, $blue, ${color.a})';
  }

  static const String _classicIcon = '''
<svg width="22" height="22" viewBox="0 0 22 22" fill="none">
  <rect x="2" y="2" width="4" height="4" rx="0.5" fill="color_main"/>
  <rect x="8" y="2" width="4" height="4" rx="0.5" fill="color_muted"/>
  <rect x="14" y="2" width="4" height="4" rx="0.5" fill="color_main"/>
  <rect x="2" y="8" width="4" height="4" rx="0.5" fill="color_muted"/>
  <rect x="8" y="8" width="4" height="4" rx="0.5" fill="color_main"/>
  <rect x="14" y="8" width="4" height="4" rx="0.5" fill="color_muted"/>
  <rect x="2" y="14" width="4" height="4" rx="0.5" fill="color_main"/>
  <rect x="8" y="14" width="4" height="4" rx="0.5" fill="color_muted"/>
  <rect x="14" y="14" width="4" height="4" rx="0.5" fill="color_muted"/>
</svg>
''';

  static const String _networkIcon = '''
<svg width="22" height="22" viewBox="0 0 22 22" fill="none">
  <circle cx="11" cy="11" r="3" fill="color_main"/>
  <circle cx="3.5" cy="5" r="2" fill="none" stroke="color_mid" stroke-width="1.3"/>
  <circle cx="18.5" cy="5" r="2" fill="none" stroke="color_mid" stroke-width="1.3"/>
  <circle cx="3.5" cy="17" r="2" fill="none" stroke="color_mid" stroke-width="1.3"/>
  <circle cx="18.5" cy="17" r="2" fill="none" stroke="color_mid" stroke-width="1.3"/>
  <line x1="5.3" y1="6" x2="9" y2="9.5" stroke="color_muted" stroke-width="1"/>
  <line x1="16.7" y1="6" x2="13" y2="9.5" stroke="color_muted" stroke-width="1"/>
  <line x1="5.3" y1="16" x2="9" y2="12.5" stroke="color_muted" stroke-width="1"/>
  <line x1="16.7" y1="16" x2="13" y2="12.5" stroke="color_muted" stroke-width="1"/>
</svg>
''';

  static const String _settingsIcon = '''
<svg width="36" height="36" viewBox="0 0 36 36" fill="none">
  <path d="M15 3 L14 7 Q12 7.5 10.5 8.5 L6.5 7 L3 10.5 L4.5 14.5 Q3.5 16 3 18 Q3.5 20 4.5 21.5 L3 25.5 L6.5 29 L10.5 27.5 Q12 28.5 14 29 L15 33 H21 L22 29 Q24 28.5 25.5 27.5 L29.5 29 L33 25.5 L31.5 21.5 Q32.5 20 33 18 Q32.5 16 31.5 14.5 L33 10.5 L29.5 7 L25.5 8.5 Q24 7.5 22 7 L21 3 Z"
    fill="none" stroke="color_main" stroke-width="1.5" stroke-linejoin="round"/>
  <circle cx="18" cy="18" r="5.5" fill="none" stroke="color_main" stroke-width="1.5"/>
</svg>
''';

  static const String _docsIcon = '''
<svg width="36" height="36" viewBox="0 0 36 36" fill="none">
  <path d="M6 4 H22 L30 12 V32 Q30 33 29 33 H6 Q5 33 5 32 V5 Q5 4 6 4 Z"
    fill="none" stroke="color_main" stroke-width="1.5" stroke-linejoin="round"/>
  <path d="M22 4 L22 12 L30 12" fill="none" stroke="color_muted" stroke-width="1.4" stroke-linejoin="round"/>
  <line x1="10" y1="17" x2="25" y2="17" stroke="color_muted" stroke-width="1.3" stroke-linecap="round"/>
  <line x1="10" y1="21" x2="25" y2="21" stroke="color_muted" stroke-width="1.3" stroke-linecap="round"/>
  <line x1="10" y1="25" x2="19" y2="25" stroke="color_muted" stroke-width="1.3" stroke-linecap="round"/>
  <path d="M27 2 L27 10 L24 8 L21 10 L21 2 Z"
    fill="color_fill" stroke="color_main" stroke-width="1.3" stroke-linejoin="round"/>
</svg>
''';

  static const String _exitIcon = '''
<svg width="38" height="38" viewBox="0 0 38 38" fill="none">
  <rect x="4" y="4" width="18" height="30" rx="2.5"
    fill="color_fill" stroke="color_main" stroke-width="1.6"/>
  <circle cx="18" cy="19" r="1.6" fill="color_main"/>
  <rect x="7" y="8" width="12" height="9" rx="1.2"
    fill="none" stroke="color_muted" stroke-width="1.1"/>
  <rect x="7" y="20" width="12" height="9" rx="1.2"
    fill="none" stroke="color_muted" stroke-width="1.1"/>
  <line x1="22" y1="19" x2="33" y2="19"
    stroke="color_main" stroke-width="1.8" stroke-linecap="round"/>
  <polyline points="28,14 33,19 28,24"
    stroke="color_main" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _monitorIcon = '''
<svg width="44" height="44" viewBox="0 0 44 44" fill="none">
  <rect x="4" y="6" width="28" height="20" rx="3" stroke="color_main" stroke-width="1.7" fill="none"/>
  <rect x="8" y="10" width="20" height="12" rx="1.5" fill="color_main" fill-opacity="0.12"/>
  <line x1="13" y1="10" x2="13" y2="22" stroke="color_main" stroke-opacity="0.35" stroke-width="1"/>
  <line x1="18" y1="10" x2="18" y2="22" stroke="color_main" stroke-opacity="0.35" stroke-width="1"/>
  <line x1="8" y1="14" x2="28" y2="14" stroke="color_main" stroke-opacity="0.35" stroke-width="1"/>
  <line x1="8" y1="18" x2="28" y2="18" stroke="color_main" stroke-opacity="0.35" stroke-width="1"/>
  <circle cx="21" cy="14.5" r="1.5" fill="color_main" fill-opacity="0.8"/>
  <path d="M18.5 22 Q21 19 23.5 22" stroke="color_main" stroke-opacity="0.8" stroke-width="1.2" stroke-linecap="round" fill="none"/>
  <line x1="18" y1="26" x2="18" y2="30" stroke="color_main" stroke-opacity="0.7" stroke-width="1.7" stroke-linecap="round"/>
  <line x1="13" y1="30" x2="23" y2="30" stroke="color_main" stroke-opacity="0.7" stroke-width="1.7" stroke-linecap="round"/>
  <circle cx="34" cy="34" r="8" fill="none" stroke="color_main" stroke-opacity="0.6" stroke-width="1.3"/>
  <path d="M29 36.5 L31 31 L34 34.5 L37 31 L39 36.5 Z" fill="none" stroke="color_main" stroke-opacity="0.9" stroke-width="1.3" stroke-linejoin="round"/>
  <line x1="29" y1="37.5" x2="39" y2="37.5" stroke="color_main" stroke-opacity="0.9" stroke-width="1.3" stroke-linecap="round"/>
</svg>
''';

  static const String _phoneIcon = '''
<svg width="44" height="44" viewBox="0 0 44 44" fill="none">
  <rect x="10" y="3" width="20" height="34" rx="4" stroke="color_main" stroke-width="1.7" fill="none"/>
  <rect x="13" y="8" width="14" height="22" rx="1.5" fill="color_main" fill-opacity="0.1"/>
  <line x1="17" y1="8" x2="17" y2="30" stroke="color_main" stroke-opacity="0.3" stroke-width="1"/>
  <line x1="21" y1="8" x2="21" y2="30" stroke="color_main" stroke-opacity="0.3" stroke-width="1"/>
  <line x1="13" y1="13" x2="27" y2="13" stroke="color_main" stroke-opacity="0.3" stroke-width="1"/>
  <line x1="13" y1="19" x2="27" y2="19" stroke="color_main" stroke-opacity="0.3" stroke-width="1"/>
  <line x1="13" y1="25" x2="27" y2="25" stroke="color_main" stroke-opacity="0.3" stroke-width="1"/>
  <circle cx="23.5" cy="21" r="1.5" fill="color_main" fill-opacity="0.8"/>
  <path d="M21 30 Q23.5 27 26 30" stroke="color_main" stroke-opacity="0.8" stroke-width="1.2" stroke-linecap="round" fill="none"/>
  <circle cx="20" cy="34.5" r="1.2" stroke="color_main" stroke-opacity="0.5" stroke-width="1.2" fill="none"/>
  <circle cx="34" cy="10" r="8" fill="none" stroke="color_main" stroke-opacity="0.6" stroke-width="1.3"/>
  <polyline points="30,10 36,10" stroke="color_main" stroke-opacity="0.9" stroke-width="1.5" stroke-linecap="round"/>
  <polyline points="33,7 36,10 33,13" stroke="color_main" stroke-opacity="0.9" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _waitIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <path d="M12 7V12L15 15" stroke="color_main" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="12" cy="12" r="9" stroke="color_main" stroke-width="2"/>
</svg>
''';

  static const String _checkIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <path d="M20 6L9 17L4 12" stroke="color_main" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const String _lockIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <rect x="5" y="11" width="14" height="10" rx="2" stroke="color_main" stroke-width="2"/>
  <path d="M8 11V7C8 4.79086 9.79086 3 12 3C14.2091 3 16 4.79086 16 7V11" stroke="color_main" stroke-width="2"/>
</svg>
''';

  static const String _searchIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <circle cx="11" cy="11" r="7" stroke="color_main" stroke-width="2"/>
  <path d="M20 20L16 16" stroke="color_main" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const String _savedGamesIcon = '''
<svg width="28" height="28" viewBox="0 0 28 28" fill="none">
  <rect x="4" y="4" width="14" height="18" rx="2" fill="none" stroke="color_main" stroke-width="1.6"/>
  <line x1="8" y1="4" x2="8" y2="22" stroke="color_main" stroke-opacity="0.5" stroke-width="1.4"/>
  <line x1="10.5" y1="9" x2="15.5" y2="9" stroke="color_main" stroke-opacity="0.6" stroke-width="1.3" stroke-linecap="round"/>
  <line x1="10.5" y1="12" x2="15.5" y2="12" stroke="color_main" stroke-opacity="0.6" stroke-width="1.3" stroke-linecap="round"/>
  <line x1="10.5" y1="15" x2="13.5" y2="15" stroke="color_main" stroke-opacity="0.6" stroke-width="1.3" stroke-linecap="round"/>
  <circle cx="21" cy="20" r="5" fill="none" stroke="color_main" stroke-opacity="0.85" stroke-width="1.4"/>
  <polygon points="21,16.5 21.7,18.9 24.2,18.9 22.2,20.4 22.9,22.8 21,21.3 19.1,22.8 19.8,20.4 17.8,18.9 20.3,18.9" fill="color_main" fill-opacity="0.85"/>
</svg>
''';

  static const String _aboutIcon = '''
<svg width="28" height="28" viewBox="0 0 28 28" fill="none">
  <circle cx="14" cy="14" r="10" stroke="color_main" stroke-opacity="0.85" stroke-width="1.6" fill="none"/>
  <circle cx="14" cy="9.5" r="1.3" fill="color_main" fill-opacity="0.85"/>
  <line x1="14" y1="13" x2="14" y2="20" stroke="color_main" stroke-opacity="0.85" stroke-width="1.8" stroke-linecap="round"/>
  <line x1="11.5" y1="20" x2="16.5" y2="20" stroke="color_main" stroke-opacity="0.7" stroke-width="1.4" stroke-linecap="round"/>
</svg>
''';

  static const String _websiteIcon = '''
<svg width="20" height="20" viewBox="0 0 20 20" fill="none">
  <circle cx="10" cy="10" r="7.5" fill="none" stroke="color_main" stroke-width="1.4"/>
  <ellipse cx="10" cy="10" rx="3.2" ry="7.5" fill="none" stroke="color_muted" stroke-width="1.2"/>
  <line x1="2.8" y1="7.5" x2="17.2" y2="7.5" stroke="color_muted" stroke-width="1.2" stroke-linecap="round"/>
  <line x1="2.8" y1="12.5" x2="17.2" y2="12.5" stroke="color_muted" stroke-width="1.2" stroke-linecap="round"/>
</svg>
''';

  static const String _privacyIcon = '''
<svg width="20" height="20" viewBox="0 0 20 20" fill="none">
  <path d="M10 2 L17 5 L17 10 C17 14 13.5 17.5 10 18.5 C6.5 17.5 3 14 3 10 L3 5 Z" fill="none" stroke="color_main" stroke-width="1.4" stroke-linejoin="round"/>
  <path d="M7 10 L9 12 L13 8" stroke="color_muted" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const String _noticesIcon = '''
<svg width="20" height="20" viewBox="0 0 20 20" fill="none">
  <rect x="3" y="2" width="11" height="15" rx="2" fill="none" stroke="color_main" stroke-width="1.4"/>
  <line x1="6" y1="6" x2="11" y2="6" stroke="color_muted" stroke-width="1.2" stroke-linecap="round"/>
  <line x1="6" y1="9" x2="11" y2="9" stroke="color_muted" stroke-width="1.2" stroke-linecap="round"/>
  <line x1="6" y1="12" x2="9" y2="12" stroke="color_muted" stroke-width="1.2" stroke-linecap="round"/>
  <circle cx="15" cy="15" r="4" fill="none" stroke="color_muted" stroke-width="1.2"/>
  <line x1="15" y1="13.5" x2="15" y2="16.5" stroke="color_main" stroke-width="1.3" stroke-linecap="round"/>
  <circle cx="15" cy="12.5" r="0.6" fill="color_main"/>
</svg>
''';

  static const String _supportIcon = '''
<svg width="20" height="20" viewBox="0 0 20 20" fill="none">
  <path d="M5 7 Q5.5 4 10 4 Q14.5 4 15 7 L16 16 H4 Z" fill="none" stroke="color_main" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M15 9 Q18 9 18 12 Q18 15 15 15" fill="none" stroke="color_main" stroke-width="1.3" stroke-linecap="round"/>
  <path d="M7 6.5 Q8 5 10 5" stroke="color_muted" stroke-width="1.1" stroke-linecap="round" fill="none"/>
  <path d="M9 4 Q9.5 2.5 9 1" stroke="color_soft" stroke-width="1.1" stroke-linecap="round" fill="none"/>
  <line x1="4" y1="16" x2="16" y2="16" stroke="color_muted" stroke-width="1.3" stroke-linecap="round"/>
</svg>
''';

  static const String _contributorsIcon = '''
<svg width="20" height="20" viewBox="0 0 20 20" fill="none">
  <circle cx="7.5" cy="6" r="2.5" fill="none" stroke="color_main" stroke-width="1.3"/>
  <path d="M3 17 Q3 12 7.5 12 Q12 12 12 17" fill="none" stroke="color_main" stroke-width="1.3" stroke-linecap="round"/>
  <circle cx="13.5" cy="6" r="2.5" fill="none" stroke="color_muted" stroke-width="1.3"/>
  <path d="M10 17 Q10.5 13 13.5 12.5 Q17 12 17 17" fill="none" stroke="color_muted" stroke-width="1.3" stroke-linecap="round"/>
</svg>
''';

  static const String _gamesIcon = '''
<svg width="28" height="28" viewBox="0 0 28 28" fill="none">
  <rect x="4" y="4" width="20" height="20" rx="2.5" stroke="color_main" stroke-opacity="0.7" stroke-width="1.4" fill="none"/>
  <rect x="4" y="4" width="5" height="5" rx="0" fill="color_main" fill-opacity="0.55"/>
  <rect x="14" y="4" width="5" height="5" rx="0" fill="color_main" fill-opacity="0.55"/>
  <rect x="9" y="9" width="5" height="5" rx="0" fill="color_main" fill-opacity="0.55"/>
  <rect x="19" y="9" width="5" height="5" rx="0" fill="color_main" fill-opacity="0.55"/>
  <rect x="4" y="14" width="5" height="5" rx="0" fill="color_main" fill-opacity="0.55"/>
  <rect x="14" y="14" width="5" height="5" rx="0" fill="color_main" fill-opacity="0.55"/>
  <rect x="9" y="19" width="5" height="5" rx="0" fill="color_main" fill-opacity="0.55"/>
  <rect x="19" y="19" width="5" height="5" rx="0" fill="color_main" fill-opacity="0.55"/>
  <path d="M11 18c0-2 1-3 2-3.5l-1-1c-.5-.5-.5-1.5 0-2s2-1 3-1c1.5 0 3 1 3 3 0 1.5-1 3-3 4.5H11z" fill="color_main" fill-opacity="0.85" stroke="color_main" stroke-opacity="0.4" stroke-width="0.5"/>
  <circle cx="12.5" cy="13" r="0.8" fill="none" stroke="color_main" stroke-width="0.5"/>
</svg>
''';

  static const String _rateIcon = '''
<svg width="20" height="20" viewBox="0 0 20 20" fill="none">
  <path d="M10 2.2 L12.35 7 L17.6 7.75 L13.8 11.45 L14.7 16.7 L10 14.2 L5.3 16.7 L6.2 11.45 L2.4 7.75 L7.65 7 Z" fill="color_muted" stroke="color_main" stroke-width="1.3" stroke-linejoin="round"/>
</svg>
''';

  static const String _winRateIcon = '''
<svg width="28" height="28" viewBox="0 0 28 28" fill="none">
  <rect x="4" y="16" width="4" height="8" rx="1.5" fill="color_main" fill-opacity="0.5"/>
  <rect x="10" y="11" width="4" height="13" rx="1.5" fill="color_main" fill-opacity="0.7"/>
  <rect x="16" y="7" width="4" height="17" rx="1.5" fill="color_main" fill-opacity="0.9"/>
  <polyline points="5,17 11,11 17,7 23,4" stroke="color_main" stroke-opacity="0.9" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
  <polygon points="23,4 20,5 22,7" fill="color_main" fill-opacity="0.9"/>
  <line x1="4" y1="24" x2="24" y2="24" stroke="color_main" stroke-opacity="0.15" stroke-width="1.2" stroke-linecap="round"/>
</svg>
''';

  static const String _resetIcon = '''
<svg width="28" height="28" viewBox="0 0 28 28" fill="none">
  <path d="M6 14a8 8 0 1 1 2.3 5.7" stroke="color_main" stroke-opacity="0.85" stroke-width="1.7" stroke-linecap="round" fill="none"/>
  <polyline points="4,18 6,14 10,16" stroke="color_main" stroke-opacity="0.85" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _clearIcon = '''
<svg width="28" height="28" viewBox="0 0 28 28" fill="none">
  <rect x="8" y="10" width="12" height="13" rx="1.5" stroke="color_main" stroke-opacity="0.85" stroke-width="1.6" fill="none"/>
  <line x1="5" y1="10" x2="23" y2="10" stroke="color_main" stroke-opacity="0.85" stroke-width="1.6" stroke-linecap="round"/>
  <path d="M11 7.5h6" stroke="color_main" stroke-opacity="0.7" stroke-width="1.5" stroke-linecap="round"/>
  <line x1="12" y1="13" x2="12" y2="20" stroke="color_main" stroke-opacity="0.6" stroke-width="1.3" stroke-linecap="round"/>
  <line x1="16" y1="13" x2="16" y2="20" stroke="color_main" stroke-opacity="0.6" stroke-width="1.3" stroke-linecap="round"/>
</svg>
''';

  static const String _lockInIcon = '''
<svg width="28" height="28" viewBox="0 0 28 28" fill="none">
  <rect x="7" y="13" width="14" height="11" rx="2.5" fill="none" stroke="color_main" stroke-opacity="0.9" stroke-width="1.6"/>
  <path d="M10 13V10a4 4 0 0 1 8 0v3" stroke="color_main" stroke-opacity="0.9" stroke-width="1.6" stroke-linecap="round" fill="none"/>
  <circle cx="14" cy="18.5" r="2" fill="none" stroke="color_main" stroke-opacity="0.75" stroke-width="1.4"/>
  <line x1="14" y1="20.5" x2="14" y2="22.5" stroke="color_main" stroke-opacity="0.75" stroke-width="1.4" stroke-linecap="round"/>
</svg>
''';

  static const String _navFirstIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <line x1="7" y1="6" x2="7" y2="18" stroke="color_main" stroke-width="2" stroke-linecap="round"/>
  <polyline points="18,6 11,12 18,18" stroke="color_main" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _hintIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <path d="M9 17.5h6M10 21h4M12 3a6 6 0 0 0-3.5 10.9c.6.5 1 1.2 1 2V16.5h5V15.9c0-.8.4-1.5 1-2A6 6 0 0 0 12 3z" stroke="color_main" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _threatIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <path d="M12 3.5L21.5 20h-19z" stroke="color_main" stroke-width="2" stroke-linejoin="round" fill="none"/>
  <line x1="12" y1="9.5" x2="12" y2="14" stroke="color_main" stroke-width="2" stroke-linecap="round"/>
  <circle cx="12" cy="17" r="1.2" fill="color_main"/>
</svg>
''';

  static const String _navPreviousIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <polyline points="15,5 8,12 15,19" stroke="color_main" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _navNextIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <polyline points="9,5 16,12 9,19" stroke="color_main" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _navLastIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <polyline points="6,6 13,12 6,18" stroke="color_main" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
  <line x1="17" y1="6" x2="17" y2="18" stroke="color_main" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const String _pauseIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <line x1="9" y1="6" x2="9" y2="18" stroke="color_main" stroke-width="2.6" stroke-linecap="round"/>
  <line x1="15" y1="6" x2="15" y2="18" stroke="color_main" stroke-width="2.6" stroke-linecap="round"/>
</svg>
''';

  static const String _playIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none">
  <path d="M8 6 L18 12 L8 18 Z" fill="color_main" stroke="color_main" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const String _openFolderIcon = '''
<svg viewBox="0 0 36 36" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M3 10 Q3 7 6 7 L13 7 L15 10 H30 Q33 10 33 13 L33 27 Q33 30 30 30 H6 Q3 30 3 27 Z"
    fill="color_fill" stroke="color_stroke" stroke-width="1.6" stroke-linejoin="round"/>
  <path d="M3 16 L5 10 H30 L33 16"
    fill="none" stroke="color_stroke_soft" stroke-width="1.3" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="18" y1="22" x2="18" y2="14" stroke="color_stroke" stroke-width="1.6" stroke-linecap="round"/>
  <polyline points="14,18 18,14 22,18" stroke="color_stroke" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _setupPresetAddIcon = '''
<svg viewBox="0 0 36 36" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="18" cy="18" r="13" fill="none" stroke="color_ring" stroke-width="1.4"/>
  <line x1="18" y1="11" x2="18" y2="25" stroke="color_plus" stroke-width="2" stroke-linecap="round"/>
  <line x1="11" y1="18" x2="25" y2="18" stroke="color_plus" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const String _shareGameIcon = '''
<svg viewBox="0 0 36 36" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="18" cy="9" r="3" fill="none" stroke="color_main" stroke-width="1.3"/>
  <path d="M14 18 Q14 13 18 13 Q22 13 22 18 Z" fill="none" stroke="color_main" stroke-width="1.3" stroke-linejoin="round"/>
  <circle cx="9" cy="26" r="2.5" fill="none" stroke="color_link" stroke-width="1.4"/>
  <circle cx="27" cy="26" r="2.5" fill="none" stroke="color_link" stroke-width="1.4"/>
  <circle cx="18" cy="20" r="2.5" fill="none" stroke="color_link" stroke-width="1.4"/>
  <line x1="11" y1="25" x2="16" y2="21.5" stroke="color_link" stroke-width="1.3"/>
  <line x1="20" y1="21.5" x2="25" y2="25" stroke="color_link" stroke-width="1.3"/>
</svg>
''';

  static const String _savedGameEditIcon = '''
<svg viewBox="0 0 38 38" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect x="22" y="3" width="9" height="22" rx="2"
    transform="rotate(40 22 3)"
    fill="color_fill" stroke="color_main" stroke-width="1.5"/>
  <path d="M6 28 L10 24 L14 28 L10 34 Z"
    fill="color_fill_soft" stroke="color_main" stroke-width="1.4" stroke-linejoin="round"/>
  <circle cx="10" cy="34" r="1.2" fill="color_main"/>
  <line x1="8.5" y1="26.5" x2="12.5" y2="30.5"
    stroke="color_divider" stroke-width="1.2" stroke-linecap="round"/>
  <line x1="5" y1="35" x2="22" y2="35"
    stroke="color_ground" stroke-width="1.4" stroke-linecap="round"/>
</svg>
''';

  static const String _savedGameDeleteIcon = '''
<svg viewBox="0 0 38 38" fill="none" xmlns="http://www.w3.org/2000/svg">
  <line x1="7" y1="13" x2="31" y2="13" stroke="color_main" stroke-width="1.6" stroke-linecap="round"/>
  <path d="M15 8 H23" stroke="color_handle" stroke-width="1.5" stroke-linecap="round"/>
  <path d="M10.5 13 L12 31.5 H26 L27.5 13 Z"
    fill="color_fill" stroke="color_main" stroke-width="1.5" stroke-linejoin="round"/>
  <line x1="16" y1="17" x2="15.2" y2="27" stroke="color_divider" stroke-width="1.3" stroke-linecap="round"/>
  <line x1="22" y1="17" x2="22.8" y2="27" stroke="color_divider" stroke-width="1.3" stroke-linecap="round"/>
  <line x1="5" y1="35" x2="22" y2="35" stroke="color_ground" stroke-width="1.4" stroke-linecap="round"/>
</svg>
''';

  static const String _editorEraseIcon = '''
<svg viewBox="0 0 36 36" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect x="6" y="16" width="18" height="10" rx="2.5"
    transform="rotate(-20 15 21)"
    fill="color_fill" stroke="color_body" stroke-width="1.5"/>
  <rect x="6" y="16" width="8" height="10" rx="2.5"
    transform="rotate(-20 15 21)"
    fill="color_tip"/>
  <line x1="13.5" y1="13" x2="10" y2="27"
    stroke="color_divider" stroke-width="1.2" stroke-linecap="round"/>
  <line x1="8" y1="30" x2="28" y2="30"
    stroke="color_ground" stroke-width="1.5" stroke-linecap="round"/>
  <line x1="20" y1="29" x2="28" y2="29"
    stroke="color_trail" stroke-width="2.5" stroke-linecap="round"/>
</svg>
''';

  static const String _editorContinueIcon = '''
<svg viewBox="0 0 36 36" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M8 18 A10 10 0 1 1 18 28"
    stroke="color_arc" stroke-width="1.4" stroke-linecap="round" fill="none"/>
  <path d="M14 12 L26 18 L14 24 Z"
    fill="color_play_fill" stroke="color_play" stroke-width="1.5" stroke-linejoin="round"/>
  <line x1="28" y1="24" x2="28" y2="30" stroke="color_tick" stroke-width="1.4" stroke-linecap="round"/>
  <polyline points="24,27 28,30 32,27" stroke="color_tick" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
''';

  static const String _editorStartIcon = '''
<svg viewBox="0 0 36 36" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="18" cy="18" r="13" fill="none" stroke="color_glow" stroke-width="3"/>
  <circle cx="18" cy="18" r="13" fill="none" stroke="color_ring" stroke-width="1.4"/>
  <path d="M13 11 L27 18 L13 25 Z"
    fill="color_play_fill" stroke="color_play" stroke-width="1.6" stroke-linejoin="round"/>
</svg>
''';
}

/// The tinted square every styled icon sits in.
///
/// The icon palettes are pastels tuned for a dark screen. On a light theme
/// they wash out against white, so there the glyph is deepened and the tint
/// behind it thickened; the hue of each badge stays the same.
/// A glossy coin with the glyph in white: the game look's icon (see
/// game_style.dart). Its colour is the one the flat badge was tinted with,
/// at full strength.
class _StyledIconBadge extends StatelessWidget {
  const _StyledIconBadge({
    required this.bgColor,
    required this.size,
    required this.child,
  });

  final Color bgColor;
  final double size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // The coin is the jewel tone the icon names (GamePalette.coin*), as it
    // is: their strengths are already matched.
    final hsl = HSLColor.fromColor(bgColor.withValues(alpha: 1));
    Color lightness(double l) => hsl.withLightness(l.clamp(0.0, 1.0)).toColor();
    final base = hsl.lightness;
    final ring = size >= 30 ? 2.0 : 1.6;
    return Container(
      width: size,
      height: size,
      // A dark ring on a light theme looks drawn on: there it is a
      // shade under the coin.
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: lightness(appThemeOf(context).isLight ? base - 0.16 : 0.12),
      ),
      padding: EdgeInsets.all(ring),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(-0.35, -0.45),
            radius: 1.0,
            stops: const [0, 0.55, 1],
            colors: [
              lightness(base + 0.12),
              lightness(base),
              lightness(base - 0.10),
            ],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: size * 0.06,
              left: size * 0.2,
              right: size * 0.2,
              height: size * 0.3,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(size),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x55FFFFFF), Color(0x00FFFFFF)],
                  ),
                ),
              ),
            ),
            // White through a mask, not a ColorFiltered: that one is how a
            // dimmed board square is found (position_editor_view_test).
            ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFF)],
              ).createShader(bounds),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
