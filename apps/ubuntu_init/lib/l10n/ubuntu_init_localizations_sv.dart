// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class UbuntuInitLocalizationsSv extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Välkommen till $distro';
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
  String get telemetryPageTitle => 'Telemetri';

  @override
  String telemetryHeader(String distro) {
    return 'Hjälp till att förbättra $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Hjälp oss att förbättra $distro genom att dela din systemdata med oss. Detta inkluderar saker som din maskinmodell, installerad programvara och den plats du valde för din tidszon.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Ja, dela systemdata med $distro-teamet';
  }

  @override
  String get telemetryLabelOff => 'Nej, dela inte systemdata';

  @override
  String get telemetryReportLabel => 'Visa den första rapporten';

  @override
  String get telemetryReportTitle => 'Rapporteringsdetaljer';

  @override
  String get telemetryLegalLabel => 'Juridiskt meddelande';

  @override
  String get telemetryCollectError =>
      'Misslyckades med att samla in telemetridata';

  @override
  String get privacyPageTitle => 'Platstjänster';

  @override
  String get privacyLocationTitle => 'Aktivera platstjänster?';

  @override
  String get privacyLocationSubtitle =>
      'Låt programmen veta din geografiska plats.\nDu kan ändra detta när som helst i Systeminställningarna.';

  @override
  String get privacyLocationEnable => 'Platstjänster';

  @override
  String get privacyPolicyLink => 'Dataintegritet';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Anslut magiskt med koden på <a href=\"https://$url\"></a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Anslut den här maskinen';

  @override
  String get ubuntuProOrAddTokenManually => 'eller lägg till en token manuellt';

  @override
  String get ubuntuProTokenTextfieldHint => 'Token';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Få det mest omfattande abonnemanget för säkerhet med öppen källkod';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Alltid kostnadsfritt för personligt bruk. 30 dagars provperiod för företag. <a href=\"https://$url\">Läs mer</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Anslut';

  @override
  String get ubuntuProTokenAttachError => 'Ogiltig token';

  @override
  String get ubuntuProTokenAttachSucess => 'Giltig token';

  @override
  String get ubuntuProTokenAttachErrorVariant => 'Ogiltig token, försök igen';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Hoppa över för nu';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Du kan alltid aktivera Ubuntu Pro senare via programmet Programvara och uppdateringar.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Aktivera Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Lägg till denna maskin till ett Ubuntu Pro-abonnemang för säkerhetsuppdateringar för ett bredare utbud av paket, fram till 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro är nu aktiverat på den här maskinen';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Du kan hantera dina Pro-tjänster med programmet Programvara och uppdateringar.';

  @override
  String get successIconSemanticLabel => 'Lyckades';

  @override
  String get closeIconSemanticLabel => 'Stäng';

  @override
  String get maximizeIconSemanticLabel => 'Maximera';

  @override
  String get minimizeIconSemanticLabel => 'Minimera';
}
