// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class UbuntuInitLocalizationsBe extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Вітаем у $distro';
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
  String get telemetryPageTitle => 'Тэлеметрыя';

  @override
  String telemetryHeader(String distro) {
    return 'Дапамажыце палепшыць $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Дапамажыце нам палепшыць $distro абагульваючы свае сістэмныя даныя з намі. Гэта ўключае наступныя звесткі: мадэль камп\'ютара, месцазнаходжанне і часавы пояс.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Так, абагуліць сістэмныя даныя з камандай $distro';
  }

  @override
  String get telemetryLabelOff => 'Не, не абагуляць сістэмныя даныя';

  @override
  String get telemetryReportLabel => 'Паказаць першую справаздачу';

  @override
  String get telemetryReportTitle => 'Падрабязнасці справаздачы';

  @override
  String get telemetryLegalLabel => 'Юрыдычныя папярэджанні';

  @override
  String get telemetryCollectError => 'Failed to collect telemetry data';

  @override
  String get privacyPageTitle => 'Службы месцазнаходжання';

  @override
  String get privacyLocationTitle => 'Уключыць службы месцазнаходжання?';

  @override
  String get privacyLocationSubtitle =>
      'Дазволіць праграмам атрымліваць доступ да вашага геаграфічнае месцазнаходжанне. Вы ў любы час можаце змяніць гэта праз сістэмныя налады.';

  @override
  String get privacyLocationEnable => 'Служба месцазнаходжання';

  @override
  String get privacyPolicyLink => 'Прыватнасць даных';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Магічнае далучэнне з гэтым кодам на <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Далучыць гэты камп\'ютар';

  @override
  String get ubuntuProOrAddTokenManually => 'або дадайце токен уручную';

  @override
  String get ubuntuProTokenTextfieldHint => 'Токен';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Атрымайце найбольш усёабдымную падпіску для бяспекі праграмнага забеспячэння з адкрытым зыходным кодам';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Заўсёды бясплатна для некамерцыйнага выкарыстання і бясплатны выпрабавальны перыяд на працягу 30 дзён для прадпрыемстваў. <a href=\"https://$url\">Даведацца больш</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Далучыць';

  @override
  String get ubuntuProTokenAttachError => 'Памылковы токен';

  @override
  String get ubuntuProTokenAttachSucess => 'Сапраўдны токен';

  @override
  String get ubuntuProTokenAttachErrorVariant => 'Памылковы токен, паўтарыць';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Пакуль прапусціць';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Вы заўсёды зможаце ўключыць Ubuntu Pro пазней праз праграму «Праграмнае забеспячэнне і абнаўленні».';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Уключыць Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Далучыць гэты камп\'ютар да падпіскі Ubuntu Pro, якая забяспечвае абнаўленні бяспекі і шырокі дыяпазон пакетаў. Падпіска дзейнічае да 2032 года.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Цяпер гэты камп\'ютар уключае падпіску Ubuntu Pro';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Вы заўсёды можаце кіраваць сваімі службамі Ubuntu Pro у праграме «Праграмнае забеспячэнне і абнаўленні».';

  @override
  String get successIconSemanticLabel => 'Success';

  @override
  String get closeIconSemanticLabel => 'Close';

  @override
  String get maximizeIconSemanticLabel => 'Maximize';

  @override
  String get minimizeIconSemanticLabel => 'Minimize';
}
