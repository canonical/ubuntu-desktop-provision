// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class UbuntuInitLocalizationsFi extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Tervetuloa, tämä on $distro';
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
    return 'Auta parantamaan ${distro}a';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Jaa järjestelmän tietoja, jotta voimme parantaa ${distro}a. Tiedot sisältävät laitemallin, asennetut ohjelmistot ja valitun aikavyöhykesijainnin.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Kyllä, jaa järjestelmän tietoja $distro-tiimille';
  }

  @override
  String get telemetryLabelOff => 'Ei, älä jaa järjestelmän tietoja';

  @override
  String get telemetryReportLabel => 'Näytä ensimmäinen raportti';

  @override
  String get telemetryReportTitle => 'Ilmoitettavat tiedot';

  @override
  String get telemetryLegalLabel => 'Lainopillinen huomautus';

  @override
  String get telemetryCollectError => 'Telemetriatietojen keräys epäonnistui';

  @override
  String get privacyPageTitle => 'Sijaintipalvelut';

  @override
  String get privacyLocationTitle => 'Otetaanko sijaintipalvelut käyttöön?';

  @override
  String get privacyLocationSubtitle =>
      'Salli sovellusten paikantaa sijaintisi.\nVoit muuttaa asetusta koska tahansa järjestelmän asetuksista.';

  @override
  String get privacyLocationEnable => 'Sijaintipalvelut';

  @override
  String get privacyPolicyLink => 'Tietosuoja';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Liitä tämä erityisellä koodilla osoitteessa <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Liitä tämä kone';

  @override
  String get ubuntuProOrAddTokenManually => 'tai lisää koodi (token) käsin';

  @override
  String get ubuntuProTokenTextfieldHint => 'Koodi';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Hanki kokonaisvaltainen avoimen lähdekoodin tietoturvapalvelu';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Henkilökohtaiseen käyttöön ilmainen, 30 päivän kokeilujakso yrityksille. <a href=\"https://$url\">Lue lisää</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Liitä';

  @override
  String get ubuntuProTokenAttachError => 'Virheellinen koodi';

  @override
  String get ubuntuProTokenAttachSucess => 'Kelvollinen koodi';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Virheellinen koodi, yritä uudelleen';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Ohita toistaiseksi';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Voit aina ottaa käyttöön Ubuntu Pron Ohjelmistot ja päivitykset -sovelluksessa.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Ota Ubuntu Pro käyttöön';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Liitä tämä kone Ubuntu Pro -tilaukseen saadaksesi tietoturvapäivityksiä laajalle valikoimalle paketteja vuoteen 2032 asti.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro on nyt käytössä tälle tietokoneelle';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Voit hallita Pro-palveluja Ohjelmistot ja päivitykset -sovelluksessa.';

  @override
  String get successIconSemanticLabel => 'Valmis';

  @override
  String get closeIconSemanticLabel => 'Sulje';

  @override
  String get maximizeIconSemanticLabel => 'Suurenna';

  @override
  String get minimizeIconSemanticLabel => 'Pienennä';
}
