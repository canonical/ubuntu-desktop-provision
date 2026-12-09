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
