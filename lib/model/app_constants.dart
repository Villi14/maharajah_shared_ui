import 'package:cupertino_ui/cupertino_ui.dart';

class AppConstants {
  AppConstants._();

  static const double pagePadding = 24;
  static const double pageHorizontalPadding = 16;
  static const double screenPanelPadding = 16;
  static const double screenPanelPaddingCompact = 14;
  static const double sectionGapS = 10;
  static const double sectionGapM = 15;
  static const double sectionGapL = 20;
  static const double sectionGapXL = 24;
  static const double sectionGapXXL = 30;
  static const double sectionGapHuge = 35;
  static const double mobileSectionGap = 16;
  static const double mobileSectionGapCompact = 8;

  static const double buttonHeight = 60;
  static const double buttonRadius = 12;
  static const double panelRadius = buttonRadius;
  static const double panelBorderWidth = 1.0;
  static const double retinaPanelBorderWidth = 0.8;
  static const double retinaHairlineBorderWidth = 0.5;
  static const double retinaDevicePixelRatioThreshold = 2.0;
  static const double heroPanelRadius = 16;
  static const double compactPanelRadius = 8;
  static const double buttonFontSize = 16;

  static double adaptivePanelBorderWidth(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return dpr >= retinaDevicePixelRatioThreshold
        ? retinaPanelBorderWidth
        : panelBorderWidth;
  }

  static double adaptiveHairlineBorderWidth(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return dpr >= retinaDevicePixelRatioThreshold
        ? retinaHairlineBorderWidth
        : panelBorderWidth;
  }

  static const double wideLayoutMinWidth = 950;
  static const double wideLayoutMinShortestSide = 540;
  static const double wideLayoutMinHeight = 600;
  static const double androidTabletLandscapeMinWidth = 600;

  static const double dialogMaxWidth = 310;
  static const double dialogMaxWidthDesktop = 465;
  static const double dialogPhoneHorizontalMargin = 32;
  static const double dialogPaddingHorizontal = 16;
  static const double dialogPaddingVertical = 30;
  static const double dialogRadius = heroPanelRadius;
  static const double dialogBorderWidth = 1.5;
  static const double dialogShadowBlur = 20;
  static const double dialogShadowSpread = 2;
  static const double dialogShadowOffsetY = 5;
  static const Duration dialogTransitionDuration = Duration(milliseconds: 250);
  static const double dialogScaleBase = 0.95;
  static const double dialogScaleDelta = 0.05;
  static const double dialogTitleFontSize = 22;
  static const double dialogBodyFontSize = 14;
  static const double dialogButtonFontSize = buttonFontSize;

  static const double headingFontSize = 32;
  static const double bodyFontSize = 16;
  static const double largeTitleFontSize = 36;
  static const double regularTitleFontSize = 24;
  static const double smallTitleFontSize = 20;
  static const double appThemeFontSize = 16;
  static const double pickerFontSize = 13;

  static const double settingsActionIconSize = 28;
  static const double settingsActionRight = 30;
  static const double settingsActionTopOffset = 30;
  static const double logoHorizontalPadding = 10;
  static const double logoTopExtraPadding = 10;
  static const double toggleRowHeight = 55;

  static const double pickerPanelHeight = 120;
  static const double pickerItemExtent = 50;
  static const double piecePreviewWidth = 80;
  static const int piecePreviewItemsCount = 6;
  static const double piecePreviewTileSize = 40;
  static const double piecePreviewPieceInset = 5;
  static const double piecePreviewPieceSize = 30;

  static const double timerBorderWidth = 2;
  static const double timerBorderRadius = compactPanelRadius;
  static const double timersGap = 10;
  static const double timersBottomGap = 14;

  static const double gameStatusSpacing = 8;
  static const double gameStatusRunSpacing = 6;
  static const double gameStatusFontSize = 24;
  static const double gameStatusActivityRadius = 7;
  static const double engineBadgeRadius = 999;
  static const double engineBadgeHorizontalPadding = 10;
  static const double engineBadgeVerticalPadding = 4;
  static const double engineBadgeFontSize = 11;
  static const double engineBadgeBackgroundOpacity = 0.14;
  static const double engineBadgeBorderOpacity = 0.35;

  static const double promotionDialogInsetHorizontal = 40;
  static const double promotionOptionSize = 42;
  static const double promotionImageHeight = 26;
  static const double promotionTitleFontSize = 17;
  static const double editorBoardMaxWidth = 420;
  static const double editorDesktopBreakpoint = 900;
  static const double editorDesktopMaxWidth = 1400;
  static const double editorDesktopBoardMaxWidth = 720;
  static const double editorDesktopSidebarWidth = 340;
  static const double editorButtonHeight = 44;
  static const double editorCompactButtonHeight = 40;
  static const double editorCompactButtonFontSize = 16;
  static const double editorCompactTitleFontSize = 24;
  static const double editorCompactLabelFontSize = 16;
  static const double editorCompactBodyFontSize = 13;
  static const double editorCompactSegmentFontSize = 13;
  static const double editorCompactPaletteButtonSize = 40;
  static const double editorCompactPalettePieceSize = 20;
  static const double editorCompactPanelPadding = 10;
  static const double editorCompactGap = 12;
  static const double editorTileSymbolFontSize = 30;
  static const double editorPaletteButtonSize = 54;
  static const double editorPaletteSymbolFontSize = 28;
  static const double editorPanelRadius = panelRadius;
  static const double editorBoardPieceSize = 34;
  static const double editorPalettePieceSize = 30;
  static const double editorBoardPieceScale = 0.82;

  static const double overlayBottomFactor = 0.15;
  static const double overlayRadius = 6;
  static const double overlayFontSize = 14;
  static const double overlayOpacity = 0.9;
  static const EdgeInsets overlayPadding = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 10,
  );
  static const Duration overlayDuration = Duration(seconds: 2);

  static const double boardOuterBorderDivisor = 25.0;
  static const double boardInnerBorderWidth = 2.0;
  static const double boardOuterRadius = 8;
  static const double boardInnerRadius = 2;
  static const double boardShadowBlur = 10;
  static const Duration boardRotationDuration = Duration(milliseconds: 600);
  static const Duration notationFadeOutDuration = Duration(milliseconds: 100);
  static const Duration notationFadeInDuration = Duration(milliseconds: 300);
  static const double notationFontSize = 10;

  static const Duration confettiDuration = Duration(seconds: 5);
  static const Duration postInitUiDelay = Duration(milliseconds: 50);
  static const Duration appModelSaveDebounce = Duration(milliseconds: 250);
  static const Duration aiMoveDelay = Duration(milliseconds: 500);
  static const Duration engineVsEngineMoveDelay = Duration(seconds: 1);
  static const Duration defaultEngineMoveDelay = Duration(seconds: 3);
  static const List<int> engineMoveDelayChoicesSeconds = [0, 1, 3];

  /// The square icon buttons of a game screen's top bar.
  static const double headerIconButtonSize = 36;

  static const int singlePlayerMode = 1;
  static const int twoPlayerMode = 2;
  static const int engineVsEngineMode = 3;
  static const int defaultAIDifficulty = 3;
  static const int aiDifficulty4 = 4;
  static const int aiDifficulty5 = 5;
  static const int playerSideRandomVariants = 2;

  static const int timeLimitNone = 0;
  static const int timeLimit15m = 15;
  static const int timeLimit30m = 30;
  static const int timeLimit45m = 45;
  static const int timeLimit60m = 60;
  static const int timeLimit90m = 90;

  /// Maximum seconds an online/LAN match may stay paused before it is resumed
  /// automatically. Mirrors the server's MaxPauseSeconds (GameSessionsController)
  /// so the client's pause countdown matches the authoritative auto-resume.
  static const int matchPauseMaxSeconds = 60;

  static const double controlsHeightBreakpoint = 700;
  static const double controlsHeightLarge = 204;
  static const double controlsHeightCompact = 134;
  static const double desktopControlsMinHeight = 320;

  static const double desktopBoardTopPadding = sectionGapL;
  static const double desktopBoardHeaderHeight = 52;
  static const double desktopBoardHeaderGap = sectionGapS;
  static const double desktopHeaderActionSize = 48;
  static const double gameStatusHeaderHeight = 41;
  static const double gameStatusHeaderFontSize = 20;
  static const double gameStatusHeaderBottomGap = 8;
  static const double gameBoardSectionGap = 10;
  static const double gameBottomHistoryGap = 12;
  static const double lanDesktopBannerReservedHeight = 140;
  static const double gameMobileSectionGap = mobileSectionGap;
  static const double editorMobileSectionGap = mobileSectionGap;

  /// Inset between stacked blocks on the phone position editor. Horizontal
  /// screen inset is only [pageHorizontalPadding] on that screen's root — do
  /// not repeat it per block or side margins double (32).
  static const double editorPhoneBlockHorizontalPadding = 0;
  static const double editorPhoneBlockVerticalPadding = sectionGapS;

  /// Tighter strip between the nav header and the board (per-side inset).
  static const double editorPhoneTitleBoardGutter = 4;

  /// Tighter strip between the board and army weight progress block.
  static const double editorPhoneBoardSummaryGutter = 4;

  /// Strip between army weight progress block and piece palette.
  static const double editorPhoneSummaryPaletteGutter = 4;

  /// Strip between piece palette card and primary controls row.
  static const double editorPhonePaletteControlsGutter = 4;

  /// Phone palette / icon grid: compact layout while shortest side is **strictly
  /// below** this (e.g. mini/SE). At 390+ (iPhone 13 class and up) use large taps.
  static const double editorPhonePaletteControlsCompactShortSideMax = 390;

  /// Inner padding for the phone position-editor palette card so the panel
  /// color shows around the piece grid.
  static const double editorPhonePaletteCardInset = 12;
  static const double editorPhonePaletteCardInsetLarge = 14;

  /// Phone icon-only palette tile (compact vs large shortest-side class).
  static const double editorPhonePaletteIconTileHeightCompact = 30;
  static const double editorPhonePaletteIconTileHeightLarge = 36;
  static const double editorPhonePalettePieceIconSizeCompact = 19;
  static const double editorPhonePalettePieceIconSizeLarge = 23;
  static const double editorPhonePaletteTileHInsetCompact = 6;
  static const double editorPhonePaletteTileHInsetLarge = 8;
  static const double editorPhonePaletteGridSpacingCompact = 4;
  static const double editorPhonePaletteGridSpacingLarge = 6;
  static const double editorPhonePaletteWeightFontCompact = 11;
  static const double editorPhonePaletteWeightFontLarge = 12;
  static const double editorPhonePalettePieceWeightGapCompact = 8;
  static const double editorPhonePalettePieceWeightGapLarge = 10;
  static const double mainMenuMobileSectionGap = mobileSectionGap;
  static const double settingsMobileSectionGap = mobileSectionGap;
  static const double settingsSectionGap = mobileSectionGap;
  static const double settingsMobileDividerGap = mobileSectionGapCompact;
  static const double tournamentMobileSectionGap = mobileSectionGap;
  static const double infoMobileSectionGap = mobileSectionGap;
  static const double gameSidebarTopOffset = 0;
  static const double gamePanelHorizontalPadding = 12;
  static const double gamePanelVerticalPadding = 10;
  static const double gamePanelCornerRadius = compactPanelRadius;
  static const double gamePanelCornerRadiusMobile = compactPanelRadius;
  static const double gamePlayerColumnsGap = sectionGapS;
  static const double gamePlayerBadgeSize = 26;
  static const double gamePlayerBadgeFontSize = 12;
  static const double gamePlayerBadgeGap = 8;
  static const double gamePlayerLabelFontSize = 12;
  static const double gameSectionTitleFontSize = 12;
  static const double gameSectionTitleLetterSpacing = 0.8;
  static const double gameMoveListFontSize = 14;
  static const double gameMoveListPaddingHorizontal = 12;
  static const double gameMoveListPaddingVertical = 10;
  static const double gameMobileCompactTimerHeight = 32;
  static const double gameControlButtonHeight = 44;
  static const double gameControlButtonRadius = compactPanelRadius;
  static const double gameControlIconSize = 18;
  static const double gameActionButtonFontSize = buttonFontSize;
  static const double desktopScreenTitleFontSize = 26;
  static const double desktopTopLabelFontSize = 12;
  static const double mobileNavButtonFontSize = 19;
  static const double phoneNavButtonFontSize = 15;
  static const double mobileScreenTitleFontSize = mobileNavButtonFontSize + 1;
  static const double mobileTopLabelFontSize = 13;
  static const double screenTopPaddingDesktop = 12;
  static const double screenTopPaddingMobile = 12;
  static const double screenHeaderContentGap = sectionGapM;
}
