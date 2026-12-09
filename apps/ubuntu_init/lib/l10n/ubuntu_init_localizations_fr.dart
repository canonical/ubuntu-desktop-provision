// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class UbuntuInitLocalizationsFr extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Bienvenue sur $distro';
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
  String get telemetryPageTitle => 'Télémétrie';

  @override
  String telemetryHeader(String distro) {
    return 'Aider à améliorer $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Aidez nous à améliorer $distro en partageant avec nous vos informations de système. Cela inclut votre modèle de machine, vos logiciels installés, votre position géographique, ou votre fuseau horaire.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Oui, partager les données du système avec l\'équipe $distro';
  }

  @override
  String get telemetryLabelOff => 'Non, ne pas partager les données du système';

  @override
  String get telemetryReportLabel => 'Voir le premier rapport';

  @override
  String get telemetryReportTitle => 'Détails du rapport';

  @override
  String get telemetryLegalLabel => 'Mentions légales';

  @override
  String get telemetryCollectError =>
      'Échec de la collecte des données de télémétrie';

  @override
  String get privacyPageTitle => 'Services de localisation';

  @override
  String get privacyLocationTitle => 'Activer les services de localisation ?';

  @override
  String get privacyLocationSubtitle =>
      'Laisser les applications accéder à votre localisation.\nVous pouvez changer ça à tout moment dans les paramètres du système.';

  @override
  String get privacyLocationEnable => 'Services de localisation';

  @override
  String get privacyPolicyLink => 'Protection des données';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Rattachement automagique avec le code à cette adresse <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Rattacher cette machine';

  @override
  String get ubuntuProOrAddTokenManually => 'ou ajouter un jeton manuellement';

  @override
  String get ubuntuProTokenTextfieldHint => 'Jeton';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Abonnez-vous à la meilleure des sécurités pour les logiciels libres';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Toujours gratuit pour un usage personnel. 30 jours d\'essai pour les entreprises. <a href=\"https://$url\">En savoir plus</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Attacher';

  @override
  String get ubuntuProTokenAttachError => 'Jeton invalide';

  @override
  String get ubuntuProTokenAttachSucess => 'Jeton valide';

  @override
  String get ubuntuProTokenAttachErrorVariant => 'Jeton invalide, réessayer';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Passer pour l\'instant';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Vous pouvez toujours activer Ubuntu Pro plus tard dans l\'application Logiciels & Mises à jour.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Activer Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Rattachez cette machine à un abonnement Ubuntu Pro for recevoir des mises à jour de sécurité pour un grand nombre de paquets, jusqu\'en 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro est maintenant activé sur cette machine';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Vous pouvez gérer vos services Pro dans l\'application Logiciels & Mises à jour.';

  @override
  String get successIconSemanticLabel => 'Succès';

  @override
  String get closeIconSemanticLabel => 'Fermer';

  @override
  String get maximizeIconSemanticLabel => 'Maximiser';

  @override
  String get minimizeIconSemanticLabel => 'Minimiser';
}
