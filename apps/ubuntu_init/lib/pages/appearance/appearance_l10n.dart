import 'package:flutter/widgets.dart';
import 'package:ubuntu_init/ubuntu_init.dart';
import 'package:yaru/yaru.dart';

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
  YaruVariant variant,
) {
  return switch (variant) {
    YaruVariant.orange => l10n.appearanceAccentOrange,
    YaruVariant.bark => l10n.appearanceAccentBark,
    YaruVariant.sage => l10n.appearanceAccentSage,
    YaruVariant.olive => l10n.appearanceAccentOlive,
    YaruVariant.viridian => l10n.appearanceAccentViridian,
    YaruVariant.prussianGreen => l10n.appearanceAccentPrussianGreen,
    YaruVariant.blue => l10n.appearanceAccentBlue,
    YaruVariant.purple => l10n.appearanceAccentPurple,
    YaruVariant.magenta => l10n.appearanceAccentMagenta,
    YaruVariant.red => l10n.appearanceAccentRed,
    _ => variant.name,
  };
}
