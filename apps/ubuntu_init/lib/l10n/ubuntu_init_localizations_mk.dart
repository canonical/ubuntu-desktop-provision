// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class UbuntuInitLocalizationsMk extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Добредојдовте во $distro';
  }

  @override
  String get welcomeLeadIntro =>
      'We guide you one step at a time, and you can skip anything.';

  @override
  String get welcomeLeadPromise =>
      'Nothing is shared and nothing is installed until you say so.';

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
    return 'Помогнете да се подобри $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Помогнете ни да го подобриме $distro така што ќе ги споделите податоците за вашиот систем. Тоа вклучува, на пример, моделот на компјутерот, инсталираниот софтвер и локацијата што ја избравте за временската зона.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Да, споделувај ги податоците за системот со тимот на $distro';
  }

  @override
  String get telemetryLabelOff => 'Не, не споделувај ги податоците за системот';

  @override
  String get telemetryReportLabel => 'Прикажи го првиот извештај';

  @override
  String get telemetryReportTitle => 'Детали за извештајот';

  @override
  String get telemetryLegalLabel => 'Правна напомена';

  @override
  String get telemetryCollectError =>
      'Собирањето телеметриски податоци не успеа';

  @override
  String get privacyPageTitle => 'Услуги за локација';

  @override
  String get privacyLocationTitle => 'Да се овозможат услугите за локација?';

  @override
  String get privacyLocationSubtitle =>
      'Дозволете им на апликациите да ја знаат вашата географска локација.\nОва можете да го промените во секое време во Поставки на системот.';

  @override
  String get privacyLocationEnable => 'Услуги за локација';

  @override
  String get privacyPolicyLink => 'Приватност на податоците';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Поврзете се автоматски со овој код на <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Поврзете го овој компјутер';

  @override
  String get ubuntuProOrAddTokenManually => 'или додајте токен рачно';

  @override
  String get ubuntuProTokenTextfieldHint => 'Токен';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Добијте ја најсеопфатната претплата за безбедност на софтвер со отворен код';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Секогаш бесплатно за лична употреба. 30 дена пробен период за компании. <a href=\"https://$url\">Дознај повеќе</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Поврзи';

  @override
  String get ubuntuProTokenAttachError => 'Неважечки токен';

  @override
  String get ubuntuProTokenAttachSucess => 'Важечки токен';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Неважечки токен, обидете се повторно';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Прескокни засега';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Ubuntu Pro секогаш можете да го овозможите подоцна преку апликацијата Software & Updates.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Овозможи Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Поврзете го овој компјутер со претплата на Ubuntu Pro за безбедносни ажурирања на поширок опсег пакети, до 2032 година.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro сега е овозможен на овој компјутер';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Со услугите на Pro можете да управувате во апликацијата Software & Updates.';

  @override
  String get successIconSemanticLabel => 'Успешно';

  @override
  String get closeIconSemanticLabel => 'Затвори';

  @override
  String get maximizeIconSemanticLabel => 'Максимизирај';

  @override
  String get minimizeIconSemanticLabel => 'Минимизирај';
}
