import 'package:flutter/widgets.dart';
import 'package:ubuntu_init/ubuntu_init.dart';

abstract class AppearanceLocalizations extends UbuntuInitLocalizations {
  AppearanceLocalizations(super.locale);

  static UbuntuInitLocalizations of(BuildContext context) {
    return Localizations.of<UbuntuInitLocalizations>(
      context,
      UbuntuInitLocalizations,
    )!;
  }
}

String appearanceAccentName(
  UbuntuInitLocalizations l10n,
  AppearanceAccent accent,
) {
  return switch (accent) {
    AppearanceAccent.blue => l10n.appearanceAccentBlue,
    AppearanceAccent.teal => l10n.appearanceAccentTeal,
    AppearanceAccent.green => l10n.appearanceAccentGreen,
    AppearanceAccent.yellow => l10n.appearanceAccentYellow,
    AppearanceAccent.orange => l10n.appearanceAccentOrange,
    AppearanceAccent.red => l10n.appearanceAccentRed,
    AppearanceAccent.pink => l10n.appearanceAccentPink,
    AppearanceAccent.purple => l10n.appearanceAccentPurple,
    AppearanceAccent.slate => l10n.appearanceAccentSlate,
    AppearanceAccent.brown => l10n.appearanceAccentBrown,
  };
}
