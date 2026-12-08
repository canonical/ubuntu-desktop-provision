// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class UbuntuInitLocalizationsPl extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Witaj w $distro';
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
    return 'Pomóż ulepszyć $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Pomóż nam ulepszyć $distro, udostępniając nam swoje dane systemowe. Obejmuje to takie elementy jak model urządzenia, zainstalowane oprogramowanie i lokalizację wybraną dla strefy czasowej.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Tak, udostępniaj dane systemowe zespołowi $distro';
  }

  @override
  String get telemetryLabelOff => 'Nie, nie udostępniaj danych systemowych';

  @override
  String get telemetryReportLabel => 'Pokaż pierwszy raport';

  @override
  String get telemetryReportTitle => 'Szczegóły raportowania';

  @override
  String get telemetryLegalLabel => 'Informacje prawne';

  @override
  String get telemetryCollectError =>
      'Nie udało się zebrać danych telemetrycznych';

  @override
  String get privacyPageTitle => 'Usługi lokalizacyjne';

  @override
  String get privacyLocationTitle => 'Włączyć usługi lokalizacyjne?';

  @override
  String get privacyLocationSubtitle =>
      'Informuj programy o swojej lokalizacji geograficznej.\nZawsze możesz to zmienić w ustawieniach systemu.';

  @override
  String get privacyLocationEnable => 'Usługi lokalizacyjne';

  @override
  String get privacyPolicyLink => 'Prywatność danych';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Podłącz szybko z tym kodem pod adresem <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Podłącz to urządzenie';

  @override
  String get ubuntuProOrAddTokenManually => 'lub dodaj token ręcznie';

  @override
  String get ubuntuProTokenTextfieldHint => 'Token';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Uzyskaj najbardziej kompleksową subskrypcję zabezpieczeń oprogramowania typu open source';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Zawsze bezpłatnie do użytku osobistego. 30-dniowy okres próbny dla przedsiębiorstw. <a href=\"https://$url\">Dowiedz się więcej</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Podłącz';

  @override
  String get ubuntuProTokenAttachError => 'Token nieprawidłowy';

  @override
  String get ubuntuProTokenAttachSucess => 'Token prawidłowy';

  @override
  String get ubuntuProTokenAttachErrorVariant => 'Token nieprawidłowy, ponów';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Pomiń na razie';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Zawsze możesz włączyć Ubuntu Pro później za pomocą aplikacji Oprogramowanie i aktualizacje.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Włącz Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Podłącz to urządzenie do subskrypcji Ubuntu Pro, aby otrzymywać aktualizacje zabezpieczeń w szerszej gamie pakietów do 2032 roku.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro włączono teraz w tym urządzeniu';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Usługami Pro możesz zarządzać w aplikacji Oprogramowanie i aktualizacje.';

  @override
  String get successIconSemanticLabel => 'Powodzenie';

  @override
  String get closeIconSemanticLabel => 'Zamknij';

  @override
  String get maximizeIconSemanticLabel => 'Maksymalizuj';

  @override
  String get minimizeIconSemanticLabel => 'Minimalizuj';
}
