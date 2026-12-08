// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class UbuntuInitLocalizationsUk extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Ласкаво просимо в $distro';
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
  String get telemetryPageTitle => 'Телеметрія';

  @override
  String telemetryHeader(String distro) {
    return 'Допомогти покращити $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Допоможіть нам покращити $distro, поділившись з нами даними вашої системи. Сюди входять такі речі, як модель вашого комп\'ютера, встановлене програмне забезпечення та місце, яке ви вибрали для свого часового поясу.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Так, поділитись системними даними з командою $distro';
  }

  @override
  String get telemetryLabelOff => 'Ні, не ділиться даними системи';

  @override
  String get telemetryReportLabel => 'Показати перший звіт';

  @override
  String get telemetryReportTitle => 'Подробиці звіту';

  @override
  String get telemetryLegalLabel => 'Правові відомості';

  @override
  String get telemetryCollectError => 'Не вдалося зібрати телеметричні дані';

  @override
  String get privacyPageTitle => 'Сервіси визначення місцезнаходження';

  @override
  String get privacyLocationTitle =>
      'Увімкнути сервіси визначення місцезнаходження?';

  @override
  String get privacyLocationSubtitle =>
      'Дозволити додаткам отримувати інформацію про ваше географічне місцезнаходження.\nВи можете змінити це будь-який час в налаштуваннях системи.';

  @override
  String get privacyLocationEnable => 'Сервіси визначення місцезнаходження';

  @override
  String get privacyPolicyLink => 'Конфіденційність даних';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Магічне прикріплення з цим кодом за адресою <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Прикріпіть цю машину';

  @override
  String get ubuntuProOrAddTokenManually => 'або додайте токен вручну';

  @override
  String get ubuntuProTokenTextfieldHint => 'Токен';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Придбайте найповнішу передплату на захист програмного забезпечення з відкритим кодом';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Завжди безплатно для особистого користування. 30-денна пробна версія для підприємств. <a href=\"https://$url\">Докладніше</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Прикріпити';

  @override
  String get ubuntuProTokenAttachError => 'Недійсний токен';

  @override
  String get ubuntuProTokenAttachSucess => 'Дійсний токен';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Недійсний токен, спробуйте ще раз';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Поки що пропустити';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Ви зможете завжди увімкнути Ubuntu Pro за допомогою Програм та оновлення.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Увімкнути Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Приєднайте цей комп\'ютер до передплати Ubuntu Pro, щоб отримати оновлення безпеки для ширшого кола пакунків до 2032 року.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'На цьому комп\'ютері ввімкнено Ubuntu Pro';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Ви можете керувати Pro-послугами у Програмах та оновленні.';

  @override
  String get successIconSemanticLabel => 'Успішно';

  @override
  String get closeIconSemanticLabel => 'Закрити';

  @override
  String get maximizeIconSemanticLabel => 'Розгорнути';

  @override
  String get minimizeIconSemanticLabel => 'Згорнути';
}
