// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class UbuntuInitLocalizationsIt extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Benvenuto in $distro';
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
    return 'Aiutaci a migliorare $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Aiutaci a migliorare $distro condividendo con noi i dati del tuo sistema. Ciò include cose come il modello della tua macchina, il software installato e la posizione che hai scelto per il tuo fuso orario.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Sì, condividi i dati di sistema con il team di $distro';
  }

  @override
  String get telemetryLabelOff => 'No, non condividere i dati di sistema';

  @override
  String get telemetryReportLabel => 'Mostra il primo rapporto';

  @override
  String get telemetryReportTitle => 'Dettagli del rapporto';

  @override
  String get telemetryLegalLabel => 'Avviso legale';

  @override
  String get telemetryCollectError =>
      'Impossibile raccogliere i dati di telemetria';

  @override
  String get privacyPageTitle => 'Servizi di localizzazione';

  @override
  String get privacyLocationTitle => 'Abilitare i servizi di localizzazione?';

  @override
  String get privacyLocationSubtitle =>
      'Consenti alle applicazioni di conoscere la tua posizione geografica.\nPuoi modificare questa impostazione in qualsiasi momento nelle impostazioni di sistema.';

  @override
  String get privacyLocationEnable => 'Servizi di localizzazione';

  @override
  String get privacyPolicyLink => 'Privacy dei dati';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Magic attach with this code at <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Collega questa macchina';

  @override
  String get ubuntuProOrAddTokenManually =>
      'oppure aggiungi un token manualmente';

  @override
  String get ubuntuProTokenTextfieldHint => 'Token';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Ottieni l\'abbonamento più completo per la sicurezza del software open source';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Sempre gratuito per uso personale. Prova di 30 giorni per le imprese. <a href=\"https://$url\">Ulteriori informazioni</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Attach';

  @override
  String get ubuntuProTokenAttachError => 'Token non valido';

  @override
  String get ubuntuProTokenAttachSucess => 'Token valido';

  @override
  String get ubuntuProTokenAttachErrorVariant => 'Token non valido, riprova';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Salta per ora';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Puoi sempre abilitare Ubuntu Pro in un secondo momento tramite l\'applicazione Software e aggiornamenti.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Abilita Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Collega questa macchina a un abbonamento Ubuntu Pro per aggiornamenti di sicurezza su una gamma più ampia di pacchetti, fino al 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro è ora abilitato su questa macchina';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Puoi gestire i tuoi servizi Pro nell\'applicazione Software e aggiornamenti.';

  @override
  String get successIconSemanticLabel => 'Successo';

  @override
  String get closeIconSemanticLabel => 'Chiudi';

  @override
  String get maximizeIconSemanticLabel => 'Massimizza';

  @override
  String get minimizeIconSemanticLabel => 'Minimizza';
}
