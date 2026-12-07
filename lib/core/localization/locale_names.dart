import 'dart:ui' show Locale;

import '../../l10n/app_localizations.dart';

/// Name of [locale] in its own language ("English", "Español", "Русский").
///
/// Language pickers show each language in its own name so people can find
/// theirs whatever language the app is in now.
String localeNativeName(Locale locale) =>
    lookupAppLocalizations(locale).languageName;
