// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class UbuntuInitLocalizationsGl extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsGl([String locale = 'gl']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Benvido a $distro';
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
  String get telemetryPageTitle => 'Telemetría';

  @override
  String telemetryHeader(String distro) {
    return 'Axuda a mellorar $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Axúdanos a mellorar $distro compartindo os datos do teu sistema connosco. Isto inclúe cousas como o modelo da túa máquina, o software instalado e a localización que escolliches para o teu fuso horario.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Si, compartir os datos do sistema co equipo de $distro';
  }

  @override
  String get telemetryLabelOff => 'Non, non compartir datos do sistema';

  @override
  String get telemetryReportLabel => 'Amosar o primeiro informe';

  @override
  String get telemetryReportTitle => 'Detalles do informe';

  @override
  String get telemetryLegalLabel => 'Aviso legal';

  @override
  String get telemetryCollectError =>
      'Non se puideron recoller datos de telemetría';

  @override
  String get privacyPageTitle => 'Servizo de localización';

  @override
  String get privacyLocationTitle => 'Activar servizos de localización?';

  @override
  String get privacyLocationSubtitle =>
      'Permite as aplicacións coñecer a túa localización xeográfica.\nPodes cambiar isto en calquera momento nas Preferencias do Sistema.';

  @override
  String get privacyLocationEnable => 'Servizo de localización';

  @override
  String get privacyPolicyLink => 'Privacidade dos datos';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Ligazón automática co código neste enderezo <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Conectar esta máquina';

  @override
  String get ubuntuProOrAddTokenManually => 'ou engadir un token manualmente';

  @override
  String get ubuntuProTokenTextfieldHint => 'Token';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Obtén a subscrición máis completa para a seguridade do software de código aberto';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Sempre gratuito para uso persoal. Proba de 30 días para empresas <a href=\"https://$url\">Saber máis</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Anexar';

  @override
  String get ubuntuProTokenAttachError => 'Token non válido';

  @override
  String get ubuntuProTokenAttachSucess => 'Token válido';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Token non válido, ténteo de novo';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Omitir por agora';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Sempre podes activar Ubuntu Pro máis tarde a través da aplicación Software e actualizacións.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Activar Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Conecta esta máquina a unha subscrición de Ubuntu Pro para obter actualizacións de seguranza nunha gama máis ampla de paquetes ata 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro xa está activado nesta máquina';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Podes xestionar os teus servizos Pro na aplicación Software e actualizacións.';

  @override
  String get successIconSemanticLabel => 'Éxito';

  @override
  String get closeIconSemanticLabel => 'Pechar';

  @override
  String get maximizeIconSemanticLabel => 'Maximizar';

  @override
  String get minimizeIconSemanticLabel => 'Minimizar';
}
