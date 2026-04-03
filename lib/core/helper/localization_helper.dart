import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/language/utils/languages.dart';

import '../language/l10n/app_localizations.dart';

bool isRTL(BuildContext context) {
  return Localizations.localeOf(context).languageCode ==
      appLanguages['ar']!.locale.languageCode;
}

AppLocalizations tr(BuildContext context) {
  return AppLocalizations.of(context)!;
}
