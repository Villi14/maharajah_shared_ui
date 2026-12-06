import 'package:flutter/widgets.dart';

/// Scripts whose fonts need more vertical room than a Latin line box gives.
///
/// Urdu is set in Nastaliq, which cascades each word diagonally and carries
/// marks well above the nominal ascent; Arabic, Devanagari and Bengali stack
/// marks above and below the baseline too. A `height` multiplier is applied to
/// the *font size*, not to the font's own metrics, so a value tuned for Latin
/// display text silently crops those scripts. Japanese and Korean are here
/// because Montserrat has no kana, kanji or Hangul: they fall back to the
/// system CJK font (Hiragino, Apple SD Gothic, Noto CJK, Yu Gothic, Malgun
/// Gothic), whose em box is fuller than Montserrat's.
const Set<String> _tallScriptLanguages = {'ar', 'ur', 'hi', 'bn', 'ja', 'ko'};

/// The line height to use for display text, or null to let the font decide.
///
/// [latin] is the tight multiplier the design calls for on Latin and Cyrillic
/// headings. For a tall script it is dropped rather than replaced with another
/// guess: the font already knows how much room its glyphs need, and no single
/// number is right for both Nastaliq and Devanagari.
///
/// Only for headings and other text set deliberately tight (roughly below
/// 1.25). Body copy at 1.4 already clears every script we ship.
double? displayLineHeight(BuildContext context, double latin) {
  final language = Localizations.localeOf(context).languageCode;
  return _tallScriptLanguages.contains(language) ? null : latin;
}
