// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class UbuntuInitLocalizationsCs extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Vítejte v $distro';
  }

  @override
  String get appearancePageTitle => 'Appearance';

  @override
  String get appearanceHeader => 'Choose your look';

  @override
  String get appearanceDescription =>
      'Pick a style and a colour. You can change them at any time in Settings.';

  @override
  String get appearanceStyleDefault => 'Default';

  @override
  String get appearanceStyleDark => 'Dark';

  @override
  String get appearanceDefaultNote =>
      'Default is light. A few apps choose their own style and may stay dark.';

  @override
  String get appearanceAccentColor => 'Accent colour';

  @override
  String get appearanceAccentOrange => 'Orange';

  @override
  String get appearanceAccentBark => 'Bark';

  @override
  String get appearanceAccentSage => 'Sage';

  @override
  String get appearanceAccentOlive => 'Olive';

  @override
  String get appearanceAccentViridian => 'Viridian';

  @override
  String get appearanceAccentPrussianGreen => 'Prussian green';

  @override
  String get appearanceAccentBlue => 'Blue';

  @override
  String get appearanceAccentPurple => 'Purple';

  @override
  String get appearanceAccentMagenta => 'Magenta';

  @override
  String get appearanceAccentRed => 'Red';

  @override
  String get telemetryPageTitle => 'Telemetrie';

  @override
  String telemetryHeader(String distro) {
    return 'Pomozte $distro vylepšit';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Pomozte nám zlepšit $distro tím, že s námi budete sdílet informace o svém systému. To zahrnuje věci, jako je model vašeho počítače, nainstalovaný software a umístění, které jste vybrali pro své časové pásmo.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Ano, sdílet údaje o systému s týmem $distro';
  }

  @override
  String get telemetryLabelOff => 'Ne, nesdílet systémové informace';

  @override
  String get telemetryReportLabel => 'Zobrazit prvotní hlášení';

  @override
  String get telemetryReportTitle => 'Podrobnosti hlášení';

  @override
  String get telemetryLegalLabel => 'Právní ustanovení';

  @override
  String get telemetryCollectError =>
      'Nepodařilo se shromáždit telemetrická data';

  @override
  String get privacyPageTitle => 'Služby určování polohy';

  @override
  String get privacyLocationTitle => 'Zapnout služby určování polohy?';

  @override
  String get privacyLocationSubtitle =>
      'Umožněte aplikacím znát vaši zeměpisnou polohu.\nToto je možné kdykoli změnit v Nastavení systému.';

  @override
  String get privacyLocationEnable => 'Služby určování polohy';

  @override
  String get privacyPolicyLink => 'Soukromí údajů';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Magicky připojte s tímto kódem na <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Připojte tento počítač';

  @override
  String get ubuntuProOrAddTokenManually => 'nebo přidejte token ručně';

  @override
  String get ubuntuProTokenTextfieldHint => 'Token';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Získejte nejkomplexnější předplatné pro zabezpečení open-source softwaru';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Vždy zdarma pro osobní použití. 30denní zkušební verze pro podniky. <a href=\"https://$url\">Více informací</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Připojit';

  @override
  String get ubuntuProTokenAttachError => 'Neplatný token';

  @override
  String get ubuntuProTokenAttachSucess => 'Platný token';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Neplatný token – zkuste ho zadat znovu';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Prozatím přeskočit';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Ubuntu Pro můžete kdykoli povolit později prostřednictvím aplikace Software a aktualizace.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Povolit Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Připojte tento počítač k předplatnému Ubuntu Pro pro aktualizace zabezpečení v širší škále balíčků do roku 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro je nyní na tomto počítači povoleno';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Své služby Pro můžete spravovat v aplikaci Software a aktualizace.';

  @override
  String get successIconSemanticLabel => 'Úspěch';

  @override
  String get closeIconSemanticLabel => 'Zavřít';

  @override
  String get maximizeIconSemanticLabel => 'Maximalizovat';

  @override
  String get minimizeIconSemanticLabel => 'Minimalizovat';
}
