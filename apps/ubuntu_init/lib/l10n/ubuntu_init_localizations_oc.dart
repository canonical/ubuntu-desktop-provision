// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Occitan (`oc`).
class UbuntuInitLocalizationsOc extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsOc([String locale = 'oc']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'La benvenguda dins $distro';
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
    return 'Ajudar a melhorar $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Ajudatz-nos a melhorar $distro en partejant amb nosautres las donadas de vòstre sistèma. Aquò inclutz causas coma lo modèl de vòstra maqina, los logicials installats e l’emplaçament que causiguèretz per la zòna orària.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Òc, partejar las donadas sistèma amb la còla de $distro';
  }

  @override
  String get telemetryLabelOff => 'Non, partejar pas cap de donadas sistèma';

  @override
  String get telemetryReportLabel => 'Veire lo primièr rapòrt';

  @override
  String get telemetryReportTitle => 'Detalhs del rapòrt';

  @override
  String get telemetryLegalLabel => 'Informacions legalas';

  @override
  String get telemetryCollectError =>
      'Fracàs de la collècta de donadas de telemetria';

  @override
  String get privacyPageTitle => 'Servicis de localizacion';

  @override
  String get privacyLocationTitle => 'Activar los servicis de localizacion ?';

  @override
  String get privacyLocationSubtitle =>
      'Permet que las aplicacions ajan accès a vòstre posicion geografica.\nO podètz cambiar quand volètz als Paramètres del sistèma.';

  @override
  String get privacyLocationEnable => 'Servicis de localizacion';

  @override
  String get privacyPolicyLink => 'Proteccion de las donadas';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Ligason magica amb aqueste còdi sus <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Ligar aquesta maquina';

  @override
  String get ubuntuProOrAddTokenManually => 'o apondre un geton manualament';

  @override
  String get ubuntuProTokenTextfieldHint => 'Geton';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Soscrivètz a l’abonament amb la melhora seguretat dels logicials liures';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Totjorn gratuit per un usatge personal. 30 jorns d’ensag per las entrepresas. <a href=\"https://$url\">Ne saber mai</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Ligar';

  @override
  String get ubuntuProTokenAttachError => 'Get on invalid';

  @override
  String get ubuntuProTokenAttachSucess => 'Get on valid';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Get on invalid, tornatz ensajar';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Passar pel moment';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Podètz totjorn activar Ubuntu Pro mai tard dins l’aplicacion Logicials e mesas a jorn.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Activar Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Ligatz aquesta maquina a un abonament Ubuntu Pro per de mesas a jorn de seguretat sus un grand nombre de paquets, fins a 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro es ara activat sus aquesta maquina';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Podètz gerir los servicis Pro dins l\'aplicacion Logicial e mesas a jorn.';

  @override
  String get successIconSemanticLabel => 'Capitada';

  @override
  String get closeIconSemanticLabel => 'Tampar';

  @override
  String get maximizeIconSemanticLabel => 'Maximizar';

  @override
  String get minimizeIconSemanticLabel => 'Minimizar';
}
