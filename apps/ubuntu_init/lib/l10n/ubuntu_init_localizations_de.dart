// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class UbuntuInitLocalizationsDe extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Willkommen bei $distro';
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
    return 'Helfen Sie mit, $distro zu verbessern';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Helfen Sie uns, $distro zu verbessern, indem Sie Ihre Systemdaten mit uns teilen. Dazu gehören Dinge wie Ihr Gerätemodell, installierte Software und der Ort, den Sie für Ihre Zeitzone ausgewählt haben.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Ja, Systemdaten mit dem $distro-Team teilen';
  }

  @override
  String get telemetryLabelOff => 'Nein, keine Systemdaten teilen';

  @override
  String get telemetryReportLabel => 'Ersten Bericht anzeigen';

  @override
  String get telemetryReportTitle => 'Einzelheiten der Berichterstattung';

  @override
  String get telemetryLegalLabel => 'Rechtlicher Hinweis';

  @override
  String get telemetryCollectError =>
      'Fehler bei der Erfassung von Telemetriedaten';

  @override
  String get privacyPageTitle => 'Standortbezogene Dienste';

  @override
  String get privacyLocationTitle => 'Standortbezogene Dienste aktivieren?';

  @override
  String get privacyLocationSubtitle =>
      'Lassen Sie Anwendungen Ihren geografischen Aufenthaltsort kennen.\nSie können dies jederzeit in den Systemeinstellungen ändern.';

  @override
  String get privacyLocationEnable => 'Standortbezogene Dienste';

  @override
  String get privacyPolicyLink => 'Datenschutz';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Magisches Anbinden mit diesem Code unter <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Dieses Gerät anbinden';

  @override
  String get ubuntuProOrAddTokenManually =>
      'oder fügen Sie manuell ein Token hinzu';

  @override
  String get ubuntuProTokenTextfieldHint => 'Token';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Holen Sie sich das umfassendste Abonnement für die Sicherheit von quelloffener Software';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Immer kostenlos für den persönlichen Gebrauch. 30-Tage-Testversion für Unternehmen. <a href=\"https://$url\">Mehr erfahren</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Anbinden';

  @override
  String get ubuntuProTokenAttachError => 'Ungültiges Token';

  @override
  String get ubuntuProTokenAttachSucess => 'Gültiges Token';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Ungültiges Token, erneut versuchen';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Vorerst überspringen';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Sie können Ubuntu Pro jederzeit später über die Anwendung Software & Aktualisierungen aktivieren.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Ubuntu Pro aktivieren';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Binden Sie dieses Gerät an ein Ubuntu Pro-Abonnement an, um Sicherheitsaktualisierungen für eine größere Anzahl von Paketen bis 2032 zu erhalten.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro ist jetzt auf diesem Gerät aktiviert';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Sie können Ihre Pro-Dienste in der Anwendung Software & Aktualisierungen verwalten.';

  @override
  String get successIconSemanticLabel => 'Erfolg';

  @override
  String get closeIconSemanticLabel => 'Schließen';

  @override
  String get maximizeIconSemanticLabel => 'Maximieren';

  @override
  String get minimizeIconSemanticLabel => 'Minimieren';
}
