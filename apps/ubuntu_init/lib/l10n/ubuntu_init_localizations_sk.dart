// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class UbuntuInitLocalizationsSk extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Vitajte v $distro';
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
  String get telemetryPageTitle => 'Telemetria';

  @override
  String telemetryHeader(String distro) {
    return 'Pomôžte vylepšiť $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Pomôžte nám vylepšiť $distro zdieľaním údajov o vašom systéme. Zahŕňa to napríklad model vášho počítača, nainštalovaný softvér a vaše zvolené časové pásmo.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Áno, zdieľať údaje o systéme s tímom $distro';
  }

  @override
  String get telemetryLabelOff => 'Nie, nezdieľať údaje o systéme';

  @override
  String get telemetryReportLabel => 'Zobraziť prvú správu';

  @override
  String get telemetryReportTitle => 'Podrobnosti o hlásení';

  @override
  String get telemetryLegalLabel => 'Právne upozornenie';

  @override
  String get telemetryCollectError =>
      'Nepodarilo sa zozbierať údaje o telemetrii';

  @override
  String get privacyPageTitle => 'Služby určovania polohy';

  @override
  String get privacyLocationTitle => 'Povoliť služby určovania polohy?';

  @override
  String get privacyLocationSubtitle =>
      'Umožňuje aplikáciám zistiť vašu geografickú polohu.\nToto nastavenie môžete kedykoľvek zmeniť v Systémových nastaveniach.';

  @override
  String get privacyLocationEnable => 'Služby určovania polohy';

  @override
  String get privacyPolicyLink => 'Ochrana osobných údajov';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Magické pripojenie s týmto kódom na <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Pripojiť tento počítač';

  @override
  String get ubuntuProOrAddTokenManually => 'alebo pridať token ručne';

  @override
  String get ubuntuProTokenTextfieldHint => 'Token';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Získajte najkomplexnejšie predplatné na ochranu softvéru s otvoreným zdrojovým kódom';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Vždy zadarmo pre osobné použitie. 30-dňová skúšobná verzia pre podniky. <a href=\"https://$url\">Ďalšie informácie</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Pripojiť';

  @override
  String get ubuntuProTokenAttachError => 'Neplatný token';

  @override
  String get ubuntuProTokenAttachSucess => 'Platný token';

  @override
  String get ubuntuProTokenAttachErrorVariant => 'Neplatný token, skúste znova';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Zatiaľ preskočiť';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Ubuntu Pro môžete vždy povoliť neskôr prostredníctvom aplikácie Softvér a aktualizácie.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Povoliť Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Pripojte tento počítač k predplatnému Ubuntu Pro na bezpečnostné aktualizácie širšej škály balíkov až do roku 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro je teraz na tomto počítači povolený';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Služby Pro môžete spravovať v aplikácii Softvér a aktualizácie.';

  @override
  String get successIconSemanticLabel => 'Úspech';

  @override
  String get closeIconSemanticLabel => 'Zavrieť';

  @override
  String get maximizeIconSemanticLabel => 'Maximalizovať';

  @override
  String get minimizeIconSemanticLabel => 'Minimalizovať';
}
