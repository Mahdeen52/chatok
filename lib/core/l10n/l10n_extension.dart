import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';
import 'bilingual_text.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  bool get isBangla => Localizations.localeOf(this).languageCode == 'bn';

  String localizedText(String en, String bn) => isBangla ? bn : en;
}

extension BilingualTextX on BilingualText {
  String localized(BuildContext context) =>
      forLanguage(Localizations.localeOf(context).languageCode);
}
