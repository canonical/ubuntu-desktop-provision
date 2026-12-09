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
