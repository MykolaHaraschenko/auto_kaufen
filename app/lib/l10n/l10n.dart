import 'package:app/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

export 'package:app/l10n/app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
