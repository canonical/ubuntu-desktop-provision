// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class UbuntuInitLocalizationsSr extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Добродошли у $distro';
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
  String get telemetryPageTitle => 'Телеметрија';

  @override
  String telemetryHeader(String distro) {
    return 'Помозите унапређењу $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Помозите нам да унапредимо $distro тако што ћете поделити податке о вашем систему са нама. Ово укључује ствари као што су модел вашег рачунара, инсталирани софтвер и локација коју сте изабрали за вашу временску зону.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Да, поделите податке о систему са $distro тимом';
  }

  @override
  String get telemetryLabelOff => 'Не, не делите податке о систему';

  @override
  String get telemetryReportLabel => 'Прикажи први извештај';

  @override
  String get telemetryReportTitle => 'Детаљи извештавања';

  @override
  String get telemetryLegalLabel => 'Правно обавештење';

  @override
  String get telemetryCollectError =>
      'Неуспешно прикупљање телеметријских података';

  @override
  String get privacyPageTitle => 'Услуге локације';

  @override
  String get privacyLocationTitle => 'Омогућити услуге локације?';

  @override
  String get privacyLocationSubtitle =>
      'Дозволите апликацијама да знају вашу географску локацију.\nМожете ово променити у било ком тренутку у Системским подешавањима.';

  @override
  String get privacyLocationEnable => 'Услуге локације';

  @override
  String get privacyPolicyLink => 'Приватност података';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Магично повезивање са овим кодом на <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Повежите овај рачунар';

  @override
  String get ubuntuProOrAddTokenManually => 'или додајте токен ручно';

  @override
  String get ubuntuProTokenTextfieldHint => 'Токен';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Добијте најкомплетнију претплату за безбедност софтвера отвореног кода';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Увек бесплатно за личну употребу. 30-дневно пробно коришћење за предузећа. <a href=\"https://$url\">Сазнајте више</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Повежи';

  @override
  String get ubuntuProTokenAttachError => 'Неважећи токен';

  @override
  String get ubuntuProTokenAttachSucess => 'Важећи токен';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Неважећи токен, покушајте поново';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Прескочи за сада';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Увек можете омогућити Ubuntu Pro касније преко апликације Софтвер и ажурирања.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Омогући Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Повежите овај рачунар са Ubuntu Pro претплатом за безбедносна ажурирања на ширем спектру пакета, до 2032. године.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro је сада омогућен на овом рачунару';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Можете управљати својим Pro услугама у апликацији Софтвер и ажурирања.';

  @override
  String get successIconSemanticLabel => 'Success';

  @override
  String get closeIconSemanticLabel => 'Close';

  @override
  String get maximizeIconSemanticLabel => 'Maximize';

  @override
  String get minimizeIconSemanticLabel => 'Minimize';
}
