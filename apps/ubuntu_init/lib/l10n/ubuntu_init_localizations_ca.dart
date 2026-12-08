// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class UbuntuInitLocalizationsCa extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Us donem la benvinguda a $distro';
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
    return 'Ajudeu perquè l’$distro sigui millor';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Compartiu dades anònimament amb l’$distro perquè puguem millorar la vostra experiència.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Sí, vull compartir dades del sistema amb l’equip de l’$distro';
  }

  @override
  String get telemetryLabelOff => 'No, no comparteixis dades del sistema';

  @override
  String get telemetryReportLabel => 'Detalls de l’informe';

  @override
  String get telemetryReportTitle => 'Detalls de l’informe';

  @override
  String get telemetryLegalLabel => 'Informació legal';

  @override
  String get telemetryCollectError =>
      'Ha fallat la col·lecció de dades de telemetria';

  @override
  String get privacyPageTitle => 'Serveis d’ubicació';

  @override
  String get privacyLocationTitle => 'Voleu activar els serveis d’ubicació?';

  @override
  String get privacyLocationSubtitle =>
      'Permeteu que les aplicacions coneguin la vostra ubicació geogràfica.\nPodeu canviar-ho en qualsevol moment als Paràmetres del sistema.';

  @override
  String get privacyLocationEnable => 'Serveis d’ubicació';

  @override
  String get privacyPolicyLink => 'Privadesa de les dades';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Magic adjunta aquest codi a <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Adjunta aquesta màquina';

  @override
  String get ubuntuProOrAddTokenManually => 'o afegeix un testimoni manualment';

  @override
  String get ubuntuProTokenTextfieldHint => 'Testimoni';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Aconsegueix la subscripció més completa per a la seguretat del programari de codi obert';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Sempre lliure per a ús personal. Assaig de 30 dies per a empreses. <a href=\"https://$url\">Més informació</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Adjunta';

  @override
  String get ubuntuProTokenAttachError => 'Testimoni no vàlid';

  @override
  String get ubuntuProTokenAttachSucess => 'Testimoni vàlid';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Testimoni no vàlid, torneu-ho a provar';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Omet per ara';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Sempre podeu activar Ubuntu Pro més tard a través de l\'aplicació d\'actualitzacions de programari.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Habilita l\'Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Adjunteu aquesta màquina a una subscripció d\'Ubuntu Pro per a actualitzacions de seguretat en una gamma més àmplia de paquets, fins al 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro ara està habilitat en aquesta màquina';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Podeu gestionar els vostres serveis Pro a l\'aplicació d\'actualitzacions de programari.';

  @override
  String get successIconSemanticLabel => 'Èxit';

  @override
  String get closeIconSemanticLabel => 'Tanca';

  @override
  String get maximizeIconSemanticLabel => 'Maximitza';

  @override
  String get minimizeIconSemanticLabel => 'Minimitza';
}
