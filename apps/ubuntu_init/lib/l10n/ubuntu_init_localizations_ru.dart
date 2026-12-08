// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class UbuntuInitLocalizationsRu extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Добро пожаловать в $distro';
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
  String get telemetryPageTitle => 'Сбор данных';

  @override
  String telemetryHeader(String distro) {
    return 'Помогите улучшить $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Помогите нам улучшить $distro, поделившись с нами данными о системе. Сюда входят такие данные, как модель вашего компьютера, установленное программное обеспечение и выбранный часовой пояс.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Да, поделиться системными данными с командой $distro';
  }

  @override
  String get telemetryLabelOff => 'Нет, не делиться системными данными';

  @override
  String get telemetryReportLabel => 'Показать первый отчет';

  @override
  String get telemetryReportTitle => 'Детали отчёта';

  @override
  String get telemetryLegalLabel => 'Правовая информация';

  @override
  String get telemetryCollectError => 'Не удалось собрать данные телеметрии';

  @override
  String get privacyPageTitle => 'Сервисы определения местоположения';

  @override
  String get privacyLocationTitle =>
      'Включить сервисы определения местоположения?';

  @override
  String get privacyLocationSubtitle =>
      'Сообщите приложениям о вашем географическом местоположении.\nЭтот параметр вы можете изменить в любое время в системных настройках.';

  @override
  String get privacyLocationEnable => 'Сервисы определения местоположения';

  @override
  String get privacyPolicyLink => 'Конфиденциальность данных';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Быстрое подключение с помощью этого кода на <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Подключите это устройство';

  @override
  String get ubuntuProOrAddTokenManually => 'или добавьте токен вручную';

  @override
  String get ubuntuProTokenTextfieldHint => 'Токен';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Получите самую полную подписку по безопасности программного обеспечения с открытым исходным кодом';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Всегда бесплатно для личного использования. 30-дневный пробный период для коммерческих целей. <a href=\"https://$url\">Подробнее</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Подключить';

  @override
  String get ubuntuProTokenAttachError => 'Недействительный токен';

  @override
  String get ubuntuProTokenAttachSucess => 'Действительный токен';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Недействительный токен, повторите попытку';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Пока пропустить';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Вы всегда можете включить Ubuntu Pro позже через приложение «Программы и обновления».';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Включить Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Подключите это устройство к подписке Ubuntu Pro, чтобы получать обновления безопасности для широкого списка пакетов до 2032 года.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Подписка Ubuntu Pro теперь задействована на этой машине';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Вы можете управлять услугами Pro в приложении «Программы и обновления».';

  @override
  String get successIconSemanticLabel => 'Успех';

  @override
  String get closeIconSemanticLabel => 'Закрыть';

  @override
  String get maximizeIconSemanticLabel => 'Развернуть';

  @override
  String get minimizeIconSemanticLabel => 'Свернуть';
}
