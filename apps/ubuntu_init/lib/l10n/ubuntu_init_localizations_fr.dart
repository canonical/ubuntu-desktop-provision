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
