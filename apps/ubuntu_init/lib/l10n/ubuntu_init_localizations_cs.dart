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
  String get welcomeLeadIntro =>
      'We guide you one step at a time, and you can skip anything.';

  @override
  String get welcomeLeadPromise =>
      'Nothing is shared and nothing is installed until you say so.';

  @override
  String get welcomePlanSemanticLabel => 'What we will set up';

  @override
  String get welcomePartAccount => 'Account';

  @override
  String get welcomePartPreferences => 'Preferences';

  @override
  String get welcomePartSoftware => 'Software';

  @override
  String get welcomePartFiles => 'Files';

  @override
  String get welcomePartReady => 'Then you are ready';

  @override
  String get welcomeSeeWhatsNew => 'See what’s new';

  @override
  String get welcomeStart => 'Start';

  @override
  String get welcomeExistingUserSubtitle =>
      'Since 26.04 LTS, two years of work.';

  @override
  String welcomeWhatsNewTitle(String distro) {
    return 'What’s new in $distro';
  }

  @override
  String get welcomeWhatsNewSubtitle =>
      'Since 26.04 LTS, two years of work. The full release notes open once setup is done.';

  @override
  String get welcomeWhatsNewBootTime => '[N] s';

  @override
  String get welcomeWhatsNewBootTimeDescription =>
      'from power button to desktop';

  @override
  String get welcomeWhatsNewMemory => '[N]%';

  @override
  String get welcomeWhatsNewMemoryDescription => 'less memory when idle';

  @override
  String get welcomeWhatsNewSecurity => '5 years';

  @override
  String get welcomeWhatsNewSecurityDescription => 'of free security updates';

  @override
  String get welcomeWhatsNewApps => 'New';

  @override
  String get welcomeWhatsNewAppsDescription =>
      'App Center, faster to find software';

  @override
  String get welcomeBackToWelcome => 'Back to welcome';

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
