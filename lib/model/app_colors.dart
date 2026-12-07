import 'package:cupertino_ui/cupertino_ui.dart';

class AppColors {
  AppColors._();

  static const Color transparent = Color(0x00000000);
  static const Color black = Color(0xFF000000);
  // Shared text colors keep labels legible over every dark theme.
  static const Color white = Color(0xFFD7DEE6);
  static const Color white70 = Color(0xFF9FAAB6);
  static const Color overlayForeground = CupertinoColors.white;
  static const Color overlayForegroundMuted = Color(0x61FFFFFF);
  static const Color overlayForegroundSoft = Color(0xE6FFFFFF);
  static const Color surfaceDarkenStrong = Color(0x42000000);
  static const Color surfaceDarkenMedium = Color(0x2E000000);

  static const Color panelBackground = Color(0x20000000);
  static const Color panelShadow = Color(0x81000000);

  /// [panelShadow] at the 16% a resting button casts - see panelShadows.
  /// The lip under a game-look panel ([panelShadows]).
  static const Color panelLip = Color(0x4D000000);
  static const Color panelDropShadow = Color(0x29000000);
  static const Color segmentedThumb = Color(0x88FFFFFF);
  static const Color iconWhiteMuted = Color(0x99FFFFFF);
  static const Color editorPaletteGreen = Color(0xCC1F7A3A);
  static const Color editorPaletteGreenSelected = Color(0xFF2FA84E);

  /// The pastel progress-bar fills: the army budget when it is exactly spent
  /// / overspent, and each side's share on the game screen (yours / the
  /// opponent's). Pastels, so they go on screen through `theme.legible`.
  static const Color progressGreen = Color(0xFF7ECF7E);
  static const Color progressRed = Color(0xFFCF7E7E);
  static const Color progressBlue = Color(0xFF8AB8F0);

  /// Post-game review marks in the move list: ?! / ? / ?? (pastels, through
  /// `theme.legible`).
  static const Color reviewInaccuracy = Color(0xFFE6CF6A);
  static const Color reviewMistake = Color(0xFFF0A35E);
  static const Color reviewBlunder = Color(0xFFF07070);
  static const Color editorPaletteProgressBlend = Color(0x80B0B0B0);
  static const Color editorPaletteProgressOverBudget = Color(0xFFFF3B30);
  static const Color editorPaletteProgressDot = Color(0xE6FFFFFF);

  static const Color dialogBarrier = Color(0x80000000);
  static const Color dialogBorder = Color(0x17FFFFFF);
  static const Color dialogShadow = Color(0x80000000);

  static const Color promotionTileBackground = Color(0x0DFFFFFF);
  static const Color promotionTileBorder = Color(0x1AFFFFFF);
  static const Color destructiveActionMuted = Color(0xFFD06F6B);
  static const Color invalidMoveHint = Color(0xFFC97070);
  static const Color heroCardShadow = Color(0x40000000);
  static const Color featureChipBackground = Color(0x14000000);
  static const Color lanOverlayLoadingBackground = Color(0xFFB95F1F);
  static const Color lanOverlayLoadingBorder = Color(0xFFFFC28E);
  static const Color notificationBannerDestructiveBorder = Color(0x99FF8A80);
  static const Color notificationBannerBackground = Color(0xFFA87719);
  static const Color notificationBannerBackgroundSoft = Color(0xFFA87719);
  static const Color notificationBannerBorderSoft = Color(0xFFFFD264);
  static const Color notificationBannerTitle = Color(0xFFFFD264);
  static const Color notificationBannerBody = Color(0x99FFC850);
  static const Color notificationBannerShadow = Color(0x33000000);

  /// The status banner (network state, pause countdowns, LAN notices) is the
  /// one surface that floats over the board, so it carries the same diagonal
  /// sheen the screens got rather than a flat ochre fill: deep in the near
  /// corner, the established tone through the middle, lifted in the far one.
  /// [notificationBannerBackgroundSoft] stays the mid stop, so the banner keeps
  /// the colour it has always read as. The two ends run deep -> light, the
  /// reverse of the screen washes, so an overlay reads as sitting above them.
  static const Color notificationBannerGradientTop = Color(0xFFC48D22);
  static const Color notificationBannerGradientDeep = Color(0xFF7C5410);
  static const LinearGradient notificationBannerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.52, 1.0],
    colors: [
      notificationBannerGradientDeep,
      notificationBannerBackgroundSoft,
      notificationBannerGradientTop,
    ],
  );

  /// The same sheen for the self-dismissing toast, which is drawn at
  /// [AppConstants.overlayOpacity] rather than opaque.
  static const LinearGradient notificationToastGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.52, 1.0],
    colors: [Color(0xE67C5410), Color(0xE6A87719), Color(0xE6C48D22)],
  );
  static const Color notificationBannerActionBackground = Color(0x40B48C3C);
  static const Color notificationBannerActionBorder = Color(0x66B48C3C);
  static const Color notificationBannerActionText = Color(0xFFFFDC82);

  /// Warmer yellow-orange from the notification palette (body text hue, full opacity).
  static const Color notificationBannerHighlightText = Color(0xFFFFC850);

  /// The status banner on a light theme. The deep ochre above lies on a pale
  /// wash like a stain, so there it turns to honey - still the banner's amber,
  /// still plainly above the screen - lettered in deep brown instead of white.
  /// The sheen runs deep -> light the same way.
  static const Color notificationBannerLightGradientDeep = Color(0xFFEFBE4E);
  static const Color notificationBannerLightBackground = Color(0xFFF6D27A);
  static const Color notificationBannerLightGradientTop = Color(0xFFFBE3A3);
  static const LinearGradient notificationBannerLightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.52, 1.0],
    colors: [
      notificationBannerLightGradientDeep,
      notificationBannerLightBackground,
      notificationBannerLightGradientTop,
    ],
  );
  static const LinearGradient notificationToastLightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.52, 1.0],
    colors: [Color(0xE6EFBE4E), Color(0xE6F6D27A), Color(0xE6FBE3A3)],
  );
  static const Color notificationBannerLightBorder = Color(0xFFC9962B);
  static const Color notificationBannerLightDestructiveBorder = Color(
    0xFFC8453B,
  );
  static const Color notificationBannerLightTitle = Color(0xFF4A3305);
  static const Color notificationBannerLightBody = Color(0xFF5C4413);
  static const Color notificationBannerLightShadow = Color(0x407A5A12);
  static const Color notificationBannerLightActionBackground = Color(
    0x4DFFFFFF,
  );
  static const Color notificationBannerLightActionBorder = Color(0x997A5A12);

  /// A selected saved-game or preset card: a gold tint behind gold text. On a
  /// light theme the pale gold text would vanish into the tint, so it takes
  /// the deep gold instead.
  static const Color selectedCardGold = Color(0xFFFFDC82);
  static const Color selectedCardGoldOnLight = Color(0xFF7A5A12);
  static const Color selectedCardGoldBackground = Color(0xFFB48C3C);

  static const Color automationOverlayBackground = Color(0xCC10161F);
  static const Color automationOverlayFailureBorder = Color(0xFFE06464);
  static const Color automationOverlayInfoBorder = Color(0xFF5EA3D6);
  static const Color automationOverlayText = Color(0xFFF4F7FB);

  /// Every screen gradient runs Top -> Glow -> Bottom -> Deep on a diagonal.
  /// 'Glow' is the same hue lifted and saturated, so light appears to fall
  /// across the screen; 'Deep' is the far corner, darker than the old bottom,
  /// which is what gives the wash its depth. Top and Bottom are unchanged, so
  /// each theme keeps the colour it has always had.
  static const Color walnutBackgroundTop = Color(0xFF2B1811);
  static const Color walnutBackgroundGlow = Color(0xFF5A2E1C);
  static const Color walnutBackgroundBottom = Color(0xFF1C1011);
  static const Color walnutBackgroundDeep = Color(0xFF0E0808);
  static const Color oceanBackgroundTop = Color(0xFF07263B);
  static const Color oceanBackgroundGlow = Color(0xFF0E4A6E);
  static const Color oceanBackgroundBottom = Color(0xFF0A1625);
  static const Color oceanBackgroundDeep = Color(0xFF040B13);
  static const Color emeraldBackgroundTop = Color(0xFF103126);
  static const Color emeraldBackgroundGlow = Color(0xFF1A5B41);
  static const Color emeraldBackgroundBottom = Color(0xFF12221C);
  static const Color emeraldBackgroundDeep = Color(0xFF070F0C);
  static const Color slateBackgroundTop = Color(0xFF26313C);
  static const Color slateBackgroundGlow = Color(0xFF3E5468);
  static const Color slateBackgroundBottom = Color(0xFF1C2530);
  static const Color slateBackgroundDeep = Color(0xFF0D1218);
  static const Color midnightBackgroundTop = Color(0xFF161A2E);
  static const Color midnightBackgroundGlow = Color(0xFF2A2F5C);
  static const Color midnightBackgroundBottom = Color(0xFF14192A);
  static const Color midnightBackgroundDeep = Color(0xFF080A14);

  /// Sky is a light theme: a pale blue wash that brightens to near
  /// white along the diagonal band and settles into a clearer blue in the far
  /// corner. Everything drawn on it takes the dark [skyThemeForeground] in
  /// place of the shared light text colour.
  static const Color skyBackgroundTop = Color(0xFFE3EFF9);
  static const Color skyBackgroundGlow = Color(0xFFF6FAFE);
  static const Color skyBackgroundBottom = Color(0xFFCFE2F3);
  static const Color skyBackgroundDeep = Color(0xFFB3D1EB);

  /// Cream is the site's own palette (maharajah.one): warm paper that fades
  /// to parchment, dark brown ink and the gold accent.
  static const Color creamBackgroundTop = Color(0xFFFCFAF7);
  static const Color creamBackgroundGlow = Color(0xFFFFFDFA);
  static const Color creamBackgroundBottom = Color(0xFFEFE9DF);
  static const Color creamBackgroundDeep = Color(0xFFE2D7C5);

  /// Mint is the light partner of Emerald: a pale green wash with deep
  /// green text.
  static const Color mintBackgroundTop = Color(0xFFE5F5ED);
  static const Color mintBackgroundGlow = Color(0xFFF6FCF8);
  static const Color mintBackgroundBottom = Color(0xFFD1ECDF);
  static const Color mintBackgroundDeep = Color(0xFFB6DECA);

  /// Mist is the light partner of Slate: a cool grey-blue haze.
  static const Color mistBackgroundTop = Color(0xFFEDF1F5);
  static const Color mistBackgroundGlow = Color(0xFFF9FBFC);
  static const Color mistBackgroundBottom = Color(0xFFDDE4EB);
  static const Color mistBackgroundDeep = Color(0xFFC6D1DC);

  /// Lavender is the light partner of Midnight: the same indigo, lifted to
  /// a pale violet wash.
  static const Color lavenderBackgroundTop = Color(0xFFECEBF8);
  static const Color lavenderBackgroundGlow = Color(0xFFF9F8FE);
  static const Color lavenderBackgroundBottom = Color(0xFFDDDBF2);
  static const Color lavenderBackgroundDeep = Color(0xFFC7C3E8);

  /// Paper is the light readability theme, as Contrast is the dark one:
  /// near-white with near-black text, firmer borders and the weakest glow.
  static const Color paperBackgroundTop = Color(0xFFFAFAFA);
  static const Color paperBackgroundGlow = Color(0xFFFFFFFF);
  static const Color paperBackgroundBottom = Color(0xFFF0F1F2);
  static const Color paperBackgroundDeep = Color(0xFFE4E6E8);
  static const Color ivoryBackgroundTop = Color(0xFFDDD4C6);
  static const Color ivoryBackgroundBottom = Color(0xFFC3B7A4);

  /// Contrast is the readability theme, so its glow is deliberately the
  /// weakest of the set: enough shape to not look flat, not enough to fight
  /// the text on top of it.
  static const Color contrastBackgroundTop = Color(0xFF293239);
  static const Color contrastBackgroundGlow = Color(0xFF3A4750);
  static const Color contrastBackgroundBottom = Color(0xFF1C2228);
  static const Color contrastBackgroundDeep = Color(0xFF0C1013);

  static const Color classicBoardLightTile = Color(0xFFF3D7B6);
  static const Color classicBoardDarkTile = Color(0xFFB87A48);
  static const Color classicBoardMoveHint = Color(0xAA3D8B5B);
  static const Color classicBoardLatestMove = Color(0x7756B6E8);

  /// A consistent red alert for check and checkmate on every board theme.
  static const Color boardCheckHint = Color(0xFFE53935);
  static const Color classicBoardBorder = Color(0xFFB87A48);
  static const Color classicBoardNotation = Color(0xFF20120C);

  static const Color oceanBoardLightTile = Color(0xFFBEE3F2);
  static const Color oceanBoardDarkTile = Color(0xFF2B6F93);
  static const Color oceanBoardMoveHint = Color(0xAA00A86B);
  static const Color oceanBoardLatestMove = Color(0x7775D3FF);
  static const Color oceanBoardBorder = Color(0xFF0E4663);
  static const Color oceanBoardNotation = Color(0xFF07263B);

  static const Color emeraldBoardLightTile = Color(0xFFD8E7D6);
  static const Color emeraldBoardDarkTile = Color(0xFF3F6E52);
  static const Color emeraldBoardMoveHint = Color(0xAA1D9E75);
  static const Color emeraldBoardLatestMove = Color(0x778FD9A8);
  static const Color emeraldBoardBorder = Color(0xFF234534);
  static const Color emeraldBoardNotation = Color(0xFF0D2018);

  static const Color walnutBoardLightTile = Color(0xFFDBCDBB);
  static const Color walnutBoardDarkTile = Color(0xFFADA094);
  static const Color walnutBoardMoveHint = Color(0xAA3F9F74);
  static const Color walnutBoardLatestMove = Color(0x779C78D6);
  static const Color walnutBoardBorder = Color(0xFF8E8677);
  static const Color walnutBoardNotation = Color(0xFF5A544A);

  static const Color woodBoardLightTile = Color(0xFFEFC288);
  static const Color woodBoardDarkTile = Color(0xFF613D27);
  static const Color woodBoardBorder = Color(0xFFEFC288);

  static const Color mahoganyBoardLightTile = Color(0xFFE5C797);
  static const Color mahoganyBoardDarkTile = Color(0xFF86442F);
  static const Color mahoganyBoardBorder = Color(0xFFE5C797);

  static const Color rosewoodBoardLightTile = Color(0xFFD3B082);
  static const Color rosewoodBoardDarkTile = Color(0xFF5A3222);
  static const Color rosewoodBoardBorder = Color(0xFFD3B082);

  static const Color slateBoardLightTile = Color(0xFFD6DCE2);
  static const Color slateBoardDarkTile = Color(0xFF6B7D8F);
  static const Color slateBoardMoveHint = Color(0xAA4BAA7A);
  static const Color slateBoardLatestMove = Color(0x7783C2E8);
  static const Color slateBoardBorder = Color(0xFF3E4C5C);
  static const Color slateBoardNotation = Color(0xFF202B35);

  static const Color midnightBoardLightTile = Color(0xFFC7D1E2);
  static const Color midnightBoardDarkTile = Color(0xFF3D4D74);
  static const Color midnightBoardMoveHint = Color(0xAA3FD08F);
  static const Color midnightBoardLatestMove = Color(0x778AB8FF);
  static const Color midnightBoardBorder = Color(0xFF263354);
  static const Color midnightBoardNotation = Color(0xFF151E33);

  static const Color ivoryBoardLightTile = Color(0xFFF4EEE3);
  static const Color ivoryBoardDarkTile = Color(0xFFC2A987);
  static const Color ivoryBoardMoveHint = Color(0xAA4E9A66);
  static const Color ivoryBoardLatestMove = Color(0x77A5C7E8);
  static const Color ivoryBoardBorder = Color(0xFF8A7358);
  static const Color ivoryBoardNotation = Color(0xFF3E2F20);

  static const Color contrastBoardLightTile = Color(0xFFE7ECEF);
  static const Color contrastBoardDarkTile = Color(0xFF56636C);
  static const Color contrastBoardMoveHint = Color(0xCC62C99B);
  static const Color contrastBoardLatestMove = Color(0xAA97C5FF);
  static const Color contrastBoardBorder = Color(0xFF2A353D);
  static const Color contrastBoardNotation = Color(0xFF182127);

  static const Color coralBoardLightTile = Color(0xFFF9F2F9);
  static const Color coralBoardDarkTile = Color(0xFFDF6344);
  static const Color coralBoardMoveHint = Color(0xAAFBEB7C);
  static const Color coralBoardLatestMove = Color(0x77FBEB7C);
  static const Color coralBoardBorder = Color(0xFFC4573C);
  static const Color coralBoardNotation = Color(0xFFB44D35);

  /// The colour the background orbs are painted in. The accents are panel
  /// tones - darker and less saturated than the wash they sit on - so painting
  /// the orbs in them laid a grey film over the screen instead of light. Each
  /// glow keeps its theme's hue, takes the purer of the wash's two
  /// saturations, and sits well clear of the gradient's own bright band.
  /// Contrast stays the weakest of the set, as it does everywhere else.
  static const Color creamThemeGlow = Color(0xFFD9B777);
  static const Color mintThemeGlow = Color(0xFF7FD1AE);
  static const Color mistThemeGlow = Color(0xFF9DB0C4);
  static const Color lavenderThemeGlow = Color(0xFFA59FE0);
  static const Color paperThemeGlow = Color(0xFFC9D0D6);
  static const Color skyThemeGlow = Color(0xFF7DBDEB);
  static const Color walnutThemeGlow = Color(0xFF8F4629);
  static const Color oceanThemeGlow = Color(0xFF0F6FA8);
  static const Color emeraldThemeGlow = Color(0xFF269267);
  static const Color slateThemeGlow = Color(0xFF435D74);
  static const Color midnightThemeGlow = Color(0xFF373F80);
  static const Color contrastThemeGlow = Color(0xFF3F4F5A);

  static const Color skyThemeAccent = Color(0xB06FA9D6);
  static const Color skyThemeAccentMuted = Color(0x66A3CBEA);

  /// Near-opaque, unlike the dark panels' translucency: a card's drop shadow
  /// shows through a see-through white panel as a grey film.
  static const Color skyThemePanelBackground = Color(0xEBFFFFFF);
  static const Color skyThemeButtonBackground = Color(0xE6FFFFFF);
  static const Color skyThemeSurfaceShade = Color(0x1F3F79A8);
  static const Color skyThemeSurfaceShadeSoft = Color(0x143F79A8);
  static const Color skyThemeCardShadow = Color(0x223F6F99);
  static const Color skyThemeDialogShadow = Color(0x403F6F99);
  static const Color skyThemePanelBorder = Color(0x4D5B8DB8);
  static const Color skyThemeMutedText = Color(0xE0355573);
  static const Color skyThemeForeground = Color(0xFF14304A);
  static const Color skyThemeForegroundMuted = Color(0xFF4E6C87);

  static const Color creamThemeAccent = Color(0xB0B48C3C);
  static const Color creamThemeAccentMuted = Color(0x40B48C3C);
  static const Color creamThemePanelBackground = Color(0xE6FFFFFF);
  static const Color creamThemePanelBorder = Color(0x1F2C241E);
  static const Color creamThemeMutedText = Color(0xE65A4E45);
  static const Color creamThemeForeground = Color(0xFF2C241E);
  static const Color creamThemeForegroundMuted = Color(0xFF6B5F56);
  static const Color creamThemeButtonBackground = Color(0xE6FFFFFF);
  static const Color creamThemeSurfaceShade = Color(0x1F8C6A2D);
  static const Color creamThemeSurfaceShadeSoft = Color(0x148C6A2D);
  static const Color creamThemeCardShadow = Color(0x1F2C241E);
  static const Color creamThemeDialogShadow = Color(0x332C241E);

  static const Color mintThemeAccent = Color(0xB05FB38F);
  static const Color mintThemeAccentMuted = Color(0x669FD8BD);
  static const Color mintThemePanelBackground = Color(0xEBFFFFFF);
  static const Color mintThemePanelBorder = Color(0x4D4E9C7C);
  static const Color mintThemeMutedText = Color(0xE0355E4E);
  static const Color mintThemeForeground = Color(0xFF12352A);
  static const Color mintThemeForegroundMuted = Color(0xFF4B6E60);
  static const Color mintThemeButtonBackground = Color(0xE6FFFFFF);
  static const Color mintThemeSurfaceShade = Color(0x1F3F8F6E);
  static const Color mintThemeSurfaceShadeSoft = Color(0x143F8F6E);
  static const Color mintThemeCardShadow = Color(0x223F7F63);
  static const Color mintThemeDialogShadow = Color(0x403F7F63);

  static const Color mistThemeAccent = Color(0xB07D93AA);
  static const Color mistThemeAccentMuted = Color(0x66A9B9C9);
  static const Color mistThemePanelBackground = Color(0xEBFFFFFF);
  static const Color mistThemePanelBorder = Color(0x4D6B7D8F);
  static const Color mistThemeMutedText = Color(0xE03E4E60);
  static const Color mistThemeForeground = Color(0xFF1E2A36);
  static const Color mistThemeForegroundMuted = Color(0xFF55657A);
  static const Color mistThemeButtonBackground = Color(0xE6FFFFFF);
  static const Color mistThemeSurfaceShade = Color(0x1F4E6680);
  static const Color mistThemeSurfaceShadeSoft = Color(0x144E6680);
  static const Color mistThemeCardShadow = Color(0x22405366);
  static const Color mistThemeDialogShadow = Color(0x40405366);

  static const Color lavenderThemeAccent = Color(0xB08A84D0);
  static const Color lavenderThemeAccentMuted = Color(0x66B5B0E6);
  static const Color lavenderThemePanelBackground = Color(0xEBFFFFFF);
  static const Color lavenderThemePanelBorder = Color(0x4D6E6AB0);
  static const Color lavenderThemeMutedText = Color(0xE0403E6E);
  static const Color lavenderThemeForeground = Color(0xFF1F1D45);
  static const Color lavenderThemeForegroundMuted = Color(0xFF5A5880);
  static const Color lavenderThemeButtonBackground = Color(0xE6FFFFFF);
  static const Color lavenderThemeSurfaceShade = Color(0x1F4F4A9A);
  static const Color lavenderThemeSurfaceShadeSoft = Color(0x144F4A9A);
  static const Color lavenderThemeCardShadow = Color(0x224A4690);
  static const Color lavenderThemeDialogShadow = Color(0x404A4690);

  static const Color paperThemeAccent = Color(0xB04A5A66);
  static const Color paperThemeAccentMuted = Color(0x668E9AA3);
  static const Color paperThemePanelBackground = Color(0xF2FFFFFF);
  static const Color paperThemePanelBorder = Color(0x662A353D);
  static const Color paperThemeMutedText = Color(0xFF323C44);
  static const Color paperThemeForeground = Color(0xFF0F1418);
  static const Color paperThemeForegroundMuted = Color(0xFF3A444C);
  static const Color paperThemeButtonBackground = Color(0xF2FFFFFF);
  static const Color paperThemeSurfaceShade = Color(0x1F1C2228);
  static const Color paperThemeSurfaceShadeSoft = Color(0x141C2228);
  static const Color paperThemeCardShadow = Color(0x1F1C2228);
  static const Color paperThemeDialogShadow = Color(0x401C2228);

  static const Color walnutThemeAccent = Color(0xB0432C1E);
  static const Color walnutThemeAccentMuted = Color(0x66302216);
  static const Color walnutThemePanelBackground = Color(0xCC120A08);
  static const Color walnutThemePanelBorder = Color(0x25DAB593);
  static const Color walnutThemeMutedText = Color(0xCCF0DCCD);

  static const Color oceanThemeAccent = Color(0xB01C3A4A);
  static const Color oceanThemeAccentMuted = Color(0x66152F3D);
  static const Color oceanThemePanelBackground = Color(0xCC06131D);
  static const Color oceanThemePanelBorder = Color(0x2591D4F4);
  static const Color oceanThemeMutedText = Color(0xCCDBF4FF);

  static const Color emeraldThemeAccent = Color(0xB01D3A2C);
  static const Color emeraldThemeAccentMuted = Color(0x66172E24);
  static const Color emeraldThemePanelBackground = Color(0xCC08150F);
  static const Color emeraldThemePanelBorder = Color(0x2594D8A9);
  static const Color emeraldThemeMutedText = Color(0xCCE4F6EA);

  static const Color slateThemeAccent = Color(0xB02A3946);
  static const Color slateThemeAccentMuted = Color(0x661F2D38);
  static const Color slateThemePanelBackground = Color(0xCC0B1218);
  static const Color slateThemePanelBorder = Color(0x25A8C3D8);
  static const Color slateThemeMutedText = Color(0xCCDCEAF7);

  static const Color midnightThemeAccent = Color(0xB0252F4F);
  static const Color midnightThemeAccentMuted = Color(0x661C2642);
  static const Color midnightThemePanelBackground = Color(0xCC0A0D18);
  static const Color midnightThemePanelBorder = Color(0x259DB2F6);
  static const Color midnightThemeMutedText = Color(0xCCDDE4FF);

  static const Color contrastThemeAccent = Color(0xB03A464E);
  static const Color contrastThemeAccentMuted = Color(0x662F3940);
  static const Color contrastThemePanelBackground = Color(0xCC10161C);
  static const Color contrastThemePanelBorder = Color(0x267B96A8);
  static const Color contrastThemeMutedText = Color(0xFFC8D1D8);

  static const CupertinoDynamicColor engineInitializing =
      CupertinoColors.systemYellow;
  static const CupertinoDynamicColor engineReady = CupertinoColors.systemGreen;
  static const CupertinoDynamicColor engineUnavailable =
      CupertinoColors.systemRed;
  static const CupertinoDynamicColor overlayBackground =
      CupertinoColors.systemGrey;
}
