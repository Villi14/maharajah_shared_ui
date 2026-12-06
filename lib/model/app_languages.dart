import 'dart:ui' show Locale;

/// One entry of the in-app language switcher.
///
/// [endonym] is the language's own name, never a translation of it: a reader
/// looking for their language scans the list for a word they recognise, and
/// "Ukrainian" written in Hindi helps nobody find Українська.
class AppLanguage {
  const AppLanguage(this.code, this.endonym);

  final String code;
  final String endonym;

  Locale get locale => Locale(code);
}

/// The languages offered by the switcher, in the same order as the language
/// dropdown on maharajah.one so the two stay recognisably one product.
///
/// Every entry needs a matching `l10n/app_<code>.arb`; the completeness test
/// guards that side, and [appLanguageCodes] guards this one.
const List<AppLanguage> appLanguages = [
  AppLanguage('en', 'English'),
  AppLanguage('uk', 'Українська'),
  AppLanguage('ru', 'Русский'),
  AppLanguage('hi', 'हिन्दी'),
  AppLanguage('es', 'Español'),
  AppLanguage('pt', 'Português'),
  AppLanguage('id', 'Bahasa Indonesia'),
  AppLanguage('fr', 'Français'),
  AppLanguage('bn', 'বাংলা'),
  AppLanguage('ur', 'اردو'),
  AppLanguage('ar', 'العربية'),
  AppLanguage('de', 'Deutsch'),
  AppLanguage('pl', 'Polski'),
  AppLanguage('tr', 'Türkçe'),
  AppLanguage('ja', '日本語'),
  AppLanguage('ko', '한국어'),
];

Set<String> get appLanguageCodes =>
    appLanguages.map((language) => language.code).toSet();

/// The endonym for [code], or null when the code is not offered — a stored
/// preference from an older build can name a language this build dropped.
String? appLanguageEndonym(String code) {
  for (final language in appLanguages) {
    if (language.code == code) return language.endonym;
  }
  return null;
}
