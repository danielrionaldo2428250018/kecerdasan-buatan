import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

/// Akses terjemahan UI — selalu pakai ini di layar/widget.
extension L10nContext on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this)!;
}
