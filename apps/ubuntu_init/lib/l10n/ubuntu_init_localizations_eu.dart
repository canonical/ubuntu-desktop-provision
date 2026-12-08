// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Basque (`eu`).
class UbuntuInitLocalizationsEu extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsEu([String locale = 'eu']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Ongi etorri ${distro}ra';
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
    return 'Lagundu $distro hobetzen';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Lagun gaitzazu $distro hobetzen sistemako datuak gurekin partekatuz. Datu hauetan doaz zure makinaren modeloa, instalatutako softwarea eta ordu-eremurako aukeratutako kokalekua.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Bai, partekatu sistemako datuak $distro taldearekin';
  }

  @override
  String get telemetryLabelOff => 'Ez, ez partekatu sistemako daturik';

  @override
  String get telemetryReportLabel => 'Erakutsi lehenengo txostena';

  @override
  String get telemetryReportTitle => 'Txostenaren xehetasunak';

  @override
  String get telemetryLegalLabel => 'Lege-oharra';

  @override
  String get telemetryCollectError => 'Huts egin du telemetria datuak biltzeak';

  @override
  String get privacyPageTitle => 'Kokapen zerbitzuak';

  @override
  String get privacyLocationTitle => 'Kokapen zerbitzuak gaitu?';

  @override
  String get privacyLocationSubtitle =>
      'Eman aplikazioei zure kokapen geografikoa jakiteko baimena.\nHau edonoiz alda dezakezu Sistemaren ezarpenetatik.';

  @override
  String get privacyLocationEnable => 'Kokapen zerbitzuak';

  @override
  String get privacyPolicyLink => 'Datuen pribatutasuna';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Erantsi magikoki hemengo kode hau erabiliz <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Erantsi makina hau';

  @override
  String get ubuntuProOrAddTokenManually => 'edo gehitu tokena eskuz';

  @override
  String get ubuntuProTokenTextfieldHint => 'Tokena';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Eskuratu kode irekiko softwarearen segurtasun harpidetzarik osoena';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Betiko dohainik erabilera pertsonalerako. 30 eguneko proba enpresentzako. <a href=\"https://$url\">Informazio gehiago</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Erantsi';

  @override
  String get ubuntuProTokenAttachError => 'Token baliogabea';

  @override
  String get ubuntuProTokenAttachSucess => 'Baliozko tokena';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Token baliogabea, saiatu berriz';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Saltatu oraingoz';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Ubuntu Pro geroago ere gaitu dezakezu Softwarea eta eguneraketak aplikaziotik.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Gaitu Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Erantsi makina hau Ubuntu Pro harpidetza bati, eta lortu segurtasun-eguneratzeak pakete sorta zabalagoarentzat 2032ra arte.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Orain Ubuntu Pro gaituta dago makina honentzat';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Zure Pro zerbitzuak kudeatzeko Softwarea eta eguneraketak aplikazioa erabil dezakezu.';

  @override
  String get successIconSemanticLabel => 'Dena ondo joan da';

  @override
  String get closeIconSemanticLabel => 'Itxi';

  @override
  String get maximizeIconSemanticLabel => 'Maximizatu';

  @override
  String get minimizeIconSemanticLabel => 'Txikitu';
}
