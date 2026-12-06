import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'game_palette.dart';

class AppTheme {
  final String name;
  final LinearGradient background;
  final Color accent;
  final Color accentMuted;

  /// The tone the background orbs are painted in - see AppColors.
  final Color glow;

  /// The panel fill of the flat look, before panels took the game palette's
  /// hue (2026-10-20).
  final Color panelBackgroundFlat;

  /// The fill of every panel: [GamePalette.panel], the buttons' hue.
  Color get panelBackground => GamePalette.of(this).panel;

  /// The thin border of the flat look, before the game look (2026-10-19)
  /// outlined every panel in [panelBorder].
  final Color panelBorderHairline;

  /// Around every panel, button and badge: the theme's game outline
  /// ([GamePalette.outline]).
  Color get panelBorder => GamePalette.of(this).outline;

  /// The edge of a panel standing on the wash. A light theme draws none
  /// (owner, 2026-10-20: the dark line looked drawn on): its panels stand out
  /// by their lip and drop shadow alone, like the move list.
  Color get panelEdge => isLight ? AppColors.transparent : panelBorder;
  final Color mutedText;

  /// Whether the wash is dark or light. It drives the Cupertino widgets and
  /// the system status bar, which have to flip with the screen behind them.
  final Brightness brightness;

  /// Text and icons drawn straight on the theme - on the wash, a panel or a
  /// themed dialog. Surfaces with a fixed colour of their own (the ochre
  /// status banner, the board, a translucent overlay) keep a fixed foreground.
  final Color foreground;
  final Color foregroundMuted;

  /// The brightest foreground: pure white on a dark theme, where a few
  /// controls (the back chevron, the move list) stand out from ordinary text.
  final Color foregroundStrong;

  /// The fill of a stand-alone button sitting on the wash.
  final Color buttonBackground;

  /// Laid over a panel to set a control or a list apart from it. On a dark
  /// theme that is a darkening; on a light one darkening turns white to grey,
  /// so it is a faint tint of the theme's own hue instead.
  final Color surfaceShade;
  final Color surfaceShadeSoft;

  /// The fill of an unselected chip, tab or tag on a panel.
  final Color chipBackground;

  /// The soft drop shadow under a large card.
  final Color cardShadow;

  /// The shadow a dialog casts on the screen behind it.
  final Color dialogShadow;

  const AppTheme({
    required this.name,
    required this.background,
    required this.accent,
    required this.accentMuted,
    required this.glow,
    required Color panelBackground,
    required Color panelBorder,
    required this.mutedText,
    this.brightness = Brightness.dark,
    this.foreground = AppColors.white,
    this.foregroundMuted = AppColors.white70,
    this.foregroundStrong = AppColors.overlayForeground,
    this.buttonBackground = AppColors.panelBackground,
    this.surfaceShade = AppColors.surfaceDarkenStrong,
    this.surfaceShadeSoft = AppColors.surfaceDarkenMedium,
    this.chipBackground = AppColors.featureChipBackground,
    this.cardShadow = AppColors.heroCardShadow,
    this.dialogShadow = AppColors.dialogShadow,
  }) : panelBackgroundFlat = panelBackground,
       panelBorderHairline = panelBorder;

  bool get isLight => brightness == Brightness.light;

  /// [color] made readable as text or a glyph on this theme. The fixed
  /// accents (the pause gold, the navigation blue) are pastels picked for a
  /// dark wash; a light one needs them pulled towards black.
  Color legible(Color color) =>
      isLight ? Color.lerp(color, AppColors.black, 0.38)! : color;

  /// The gold a selected card or option is lettered in.
  Color get selectedGold =>
      isLight ? AppColors.selectedCardGoldOnLight : AppColors.selectedCardGold;
}

/// The screen gradient is diagonal and has four stops rather than two: the
/// bright band sits about a third of the way down and the far corner is the
/// darkest tone, which reads as light crossing the screen instead of a flat
/// wash. Every theme shares the geometry; only the four colours differ.
const Alignment _backgroundBegin = Alignment.topLeft;
const Alignment _backgroundEnd = Alignment.bottomRight;
const List<double> _backgroundStops = [0.0, 0.34, 0.72, 1.0];

/// The theme a fresh install opens in, and what a widget shows when it is
/// built with no app model above it.
const AppTheme defaultAppTheme = AppTheme(
  name: 'Ocean',
  background: LinearGradient(
    begin: _backgroundBegin,
    end: _backgroundEnd,
    stops: _backgroundStops,
    colors: [
      AppColors.oceanBackgroundTop,
      AppColors.oceanBackgroundGlow,
      AppColors.oceanBackgroundBottom,
      AppColors.oceanBackgroundDeep,
    ],
  ),
  accent: AppColors.oceanThemeAccent,
  accentMuted: AppColors.oceanThemeAccentMuted,
  glow: AppColors.oceanThemeGlow,
  panelBackground: AppColors.oceanThemePanelBackground,
  panelBorder: AppColors.oceanThemePanelBorder,
  mutedText: AppColors.oceanThemeMutedText,
);

/// The six dark themes first, then their six light partners in the same order:
/// the light partner of the dark theme at index i sits at i + 6. The choice is
/// stored by name, so the order can change without moving anyone's theme.
const List<AppTheme> themeList = [
  defaultAppTheme,
  AppTheme(
    name: 'Walnut',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.walnutBackgroundTop,
        AppColors.walnutBackgroundGlow,
        AppColors.walnutBackgroundBottom,
        AppColors.walnutBackgroundDeep,
      ],
    ),
    accent: AppColors.walnutThemeAccent,
    accentMuted: AppColors.walnutThemeAccentMuted,
    glow: AppColors.walnutThemeGlow,
    panelBackground: AppColors.walnutThemePanelBackground,
    panelBorder: AppColors.walnutThemePanelBorder,
    mutedText: AppColors.walnutThemeMutedText,
  ),
  AppTheme(
    name: 'Emerald',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.emeraldBackgroundTop,
        AppColors.emeraldBackgroundGlow,
        AppColors.emeraldBackgroundBottom,
        AppColors.emeraldBackgroundDeep,
      ],
    ),
    accent: AppColors.emeraldThemeAccent,
    accentMuted: AppColors.emeraldThemeAccentMuted,
    glow: AppColors.emeraldThemeGlow,
    panelBackground: AppColors.emeraldThemePanelBackground,
    panelBorder: AppColors.emeraldThemePanelBorder,
    mutedText: AppColors.emeraldThemeMutedText,
  ),
  AppTheme(
    name: 'Slate',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.slateBackgroundTop,
        AppColors.slateBackgroundGlow,
        AppColors.slateBackgroundBottom,
        AppColors.slateBackgroundDeep,
      ],
    ),
    accent: AppColors.slateThemeAccent,
    accentMuted: AppColors.slateThemeAccentMuted,
    glow: AppColors.slateThemeGlow,
    panelBackground: AppColors.slateThemePanelBackground,
    panelBorder: AppColors.slateThemePanelBorder,
    mutedText: AppColors.slateThemeMutedText,
  ),
  AppTheme(
    name: 'Midnight',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.midnightBackgroundTop,
        AppColors.midnightBackgroundGlow,
        AppColors.midnightBackgroundBottom,
        AppColors.midnightBackgroundDeep,
      ],
    ),
    accent: AppColors.midnightThemeAccent,
    accentMuted: AppColors.midnightThemeAccentMuted,
    glow: AppColors.midnightThemeGlow,
    panelBackground: AppColors.midnightThemePanelBackground,
    panelBorder: AppColors.midnightThemePanelBorder,
    mutedText: AppColors.midnightThemeMutedText,
  ),
  AppTheme(
    name: 'Contrast',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.contrastBackgroundTop,
        AppColors.contrastBackgroundGlow,
        AppColors.contrastBackgroundBottom,
        AppColors.contrastBackgroundDeep,
      ],
    ),
    accent: AppColors.contrastThemeAccent,
    accentMuted: AppColors.contrastThemeAccentMuted,
    glow: AppColors.contrastThemeGlow,
    panelBackground: AppColors.contrastThemePanelBackground,
    panelBorder: AppColors.contrastThemePanelBorder,
    mutedText: AppColors.contrastThemeMutedText,
  ),
  AppTheme(
    name: 'Sky',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.skyBackgroundTop,
        AppColors.skyBackgroundGlow,
        AppColors.skyBackgroundBottom,
        AppColors.skyBackgroundDeep,
      ],
    ),
    accent: AppColors.skyThemeAccent,
    accentMuted: AppColors.skyThemeAccentMuted,
    glow: AppColors.skyThemeGlow,
    panelBackground: AppColors.skyThemePanelBackground,
    panelBorder: AppColors.skyThemePanelBorder,
    mutedText: AppColors.skyThemeMutedText,
    brightness: Brightness.light,
    foreground: AppColors.skyThemeForeground,
    foregroundMuted: AppColors.skyThemeForegroundMuted,
    foregroundStrong: AppColors.skyThemeForeground,
    buttonBackground: AppColors.skyThemeButtonBackground,
    surfaceShade: AppColors.skyThemeSurfaceShade,
    surfaceShadeSoft: AppColors.skyThemeSurfaceShadeSoft,
    chipBackground: AppColors.skyThemeSurfaceShadeSoft,
    cardShadow: AppColors.skyThemeCardShadow,
    dialogShadow: AppColors.skyThemeDialogShadow,
  ),
  AppTheme(
    name: 'Cream',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.creamBackgroundTop,
        AppColors.creamBackgroundGlow,
        AppColors.creamBackgroundBottom,
        AppColors.creamBackgroundDeep,
      ],
    ),
    accent: AppColors.creamThemeAccent,
    accentMuted: AppColors.creamThemeAccentMuted,
    glow: AppColors.creamThemeGlow,
    panelBackground: AppColors.creamThemePanelBackground,
    panelBorder: AppColors.creamThemePanelBorder,
    mutedText: AppColors.creamThemeMutedText,
    brightness: Brightness.light,
    foreground: AppColors.creamThemeForeground,
    foregroundMuted: AppColors.creamThemeForegroundMuted,
    foregroundStrong: AppColors.creamThemeForeground,
    buttonBackground: AppColors.creamThemeButtonBackground,
    surfaceShade: AppColors.creamThemeSurfaceShade,
    surfaceShadeSoft: AppColors.creamThemeSurfaceShadeSoft,
    chipBackground: AppColors.creamThemeSurfaceShadeSoft,
    cardShadow: AppColors.creamThemeCardShadow,
    dialogShadow: AppColors.creamThemeDialogShadow,
  ),
  AppTheme(
    name: 'Mint',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.mintBackgroundTop,
        AppColors.mintBackgroundGlow,
        AppColors.mintBackgroundBottom,
        AppColors.mintBackgroundDeep,
      ],
    ),
    accent: AppColors.mintThemeAccent,
    accentMuted: AppColors.mintThemeAccentMuted,
    glow: AppColors.mintThemeGlow,
    panelBackground: AppColors.mintThemePanelBackground,
    panelBorder: AppColors.mintThemePanelBorder,
    mutedText: AppColors.mintThemeMutedText,
    brightness: Brightness.light,
    foreground: AppColors.mintThemeForeground,
    foregroundMuted: AppColors.mintThemeForegroundMuted,
    foregroundStrong: AppColors.mintThemeForeground,
    buttonBackground: AppColors.mintThemeButtonBackground,
    surfaceShade: AppColors.mintThemeSurfaceShade,
    surfaceShadeSoft: AppColors.mintThemeSurfaceShadeSoft,
    chipBackground: AppColors.mintThemeSurfaceShadeSoft,
    cardShadow: AppColors.mintThemeCardShadow,
    dialogShadow: AppColors.mintThemeDialogShadow,
  ),
  AppTheme(
    name: 'Mist',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.mistBackgroundTop,
        AppColors.mistBackgroundGlow,
        AppColors.mistBackgroundBottom,
        AppColors.mistBackgroundDeep,
      ],
    ),
    accent: AppColors.mistThemeAccent,
    accentMuted: AppColors.mistThemeAccentMuted,
    glow: AppColors.mistThemeGlow,
    panelBackground: AppColors.mistThemePanelBackground,
    panelBorder: AppColors.mistThemePanelBorder,
    mutedText: AppColors.mistThemeMutedText,
    brightness: Brightness.light,
    foreground: AppColors.mistThemeForeground,
    foregroundMuted: AppColors.mistThemeForegroundMuted,
    foregroundStrong: AppColors.mistThemeForeground,
    buttonBackground: AppColors.mistThemeButtonBackground,
    surfaceShade: AppColors.mistThemeSurfaceShade,
    surfaceShadeSoft: AppColors.mistThemeSurfaceShadeSoft,
    chipBackground: AppColors.mistThemeSurfaceShadeSoft,
    cardShadow: AppColors.mistThemeCardShadow,
    dialogShadow: AppColors.mistThemeDialogShadow,
  ),
  AppTheme(
    name: 'Lavender',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.lavenderBackgroundTop,
        AppColors.lavenderBackgroundGlow,
        AppColors.lavenderBackgroundBottom,
        AppColors.lavenderBackgroundDeep,
      ],
    ),
    accent: AppColors.lavenderThemeAccent,
    accentMuted: AppColors.lavenderThemeAccentMuted,
    glow: AppColors.lavenderThemeGlow,
    panelBackground: AppColors.lavenderThemePanelBackground,
    panelBorder: AppColors.lavenderThemePanelBorder,
    mutedText: AppColors.lavenderThemeMutedText,
    brightness: Brightness.light,
    foreground: AppColors.lavenderThemeForeground,
    foregroundMuted: AppColors.lavenderThemeForegroundMuted,
    foregroundStrong: AppColors.lavenderThemeForeground,
    buttonBackground: AppColors.lavenderThemeButtonBackground,
    surfaceShade: AppColors.lavenderThemeSurfaceShade,
    surfaceShadeSoft: AppColors.lavenderThemeSurfaceShadeSoft,
    chipBackground: AppColors.lavenderThemeSurfaceShadeSoft,
    cardShadow: AppColors.lavenderThemeCardShadow,
    dialogShadow: AppColors.lavenderThemeDialogShadow,
  ),
  AppTheme(
    name: 'Paper',
    background: LinearGradient(
      begin: _backgroundBegin,
      end: _backgroundEnd,
      stops: _backgroundStops,
      colors: [
        AppColors.paperBackgroundTop,
        AppColors.paperBackgroundGlow,
        AppColors.paperBackgroundBottom,
        AppColors.paperBackgroundDeep,
      ],
    ),
    accent: AppColors.paperThemeAccent,
    accentMuted: AppColors.paperThemeAccentMuted,
    glow: AppColors.paperThemeGlow,
    panelBackground: AppColors.paperThemePanelBackground,
    panelBorder: AppColors.paperThemePanelBorder,
    mutedText: AppColors.paperThemeMutedText,
    brightness: Brightness.light,
    foreground: AppColors.paperThemeForeground,
    foregroundMuted: AppColors.paperThemeForegroundMuted,
    foregroundStrong: AppColors.paperThemeForeground,
    buttonBackground: AppColors.paperThemeButtonBackground,
    surfaceShade: AppColors.paperThemeSurfaceShade,
    surfaceShadeSoft: AppColors.paperThemeSurfaceShadeSoft,
    chipBackground: AppColors.paperThemeSurfaceShadeSoft,
    cardShadow: AppColors.paperThemeCardShadow,
    dialogShadow: AppColors.paperThemeDialogShadow,
  ),
];
