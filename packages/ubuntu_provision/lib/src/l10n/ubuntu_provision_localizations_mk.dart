// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_provision_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class UbuntuProvisionLocalizationsMk extends UbuntuProvisionLocalizations {
  UbuntuProvisionLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get accessibilityPageTitle => 'Пристапност';

  @override
  String accessibilityPageHeader(String DISTRO) {
    return 'Пристапност во $DISTRO';
  }

  @override
  String accessibilityPageBody(String DISTRO) {
    return 'Прилагодете го $DISTRO на вашите потреби пред поставувањето. Подоцна можете да ги промените во апликацијата Поставки.';
  }

  @override
  String get accessibilitySeeingLabel => 'Вид';

  @override
  String get accessibilityHearingLabel => 'Слух';

  @override
  String get accessibilityTypingLabel => 'Пишување';

  @override
  String get accessibilityPointingLabel => 'Покажување и кликање';

  @override
  String get accessibilityZoomLabel => 'Зумирање';

  @override
  String get accessibilityHighContrastLabel => 'Висок контраст';

  @override
  String get accessibilityLargeTextLabel => 'Голем текст';

  @override
  String get accessibilityReduceAnimationLabel => 'Намали ги анимациите';

  @override
  String get accessibilityScreenReaderLabel => 'Читач на екран';

  @override
  String get accessibilityVisualAlertsLabel => 'Визуелни предупредувања';

  @override
  String get accessibilityStickKeysLabel => 'Лепливи копчиња';

  @override
  String get accessibilitySlowKeysLabel => 'Бавни копчиња';

  @override
  String get accessibilityMouseKeysLabel => 'Копчиња за глушецот';

  @override
  String get accessibilityDesktopZoomLabel => 'Зумирање на работната површина';

  @override
  String get errorPageTitle => 'Нешто тргна наопаку';

  @override
  String get errorPageUnexpected =>
      'Ни е жал, но не знаеме која е грешката. Може да се обидете да го рестартирате компјутерот и повторно да ја започнете инсталацијата. Може и да го <a>пријавите проблемот</a>.';

  @override
  String errorPageUbuntuBug(String SNAP) {
    return 'За да испратите автоматска пријава за грешка со соодветните информации за дебагирање, извршете <pre>sudo ubuntu-bug $SNAP</pre> во терминал или од командната конзола (Alt+F2).';
  }

  @override
  String get errorPageShowLog => 'Прикажи дневник';

  @override
  String get errorPageHideLog => 'Скриј дневник';

  @override
  String get errorPageTechnicalDetails => 'Технички детали';

  @override
  String get restart => 'Рестартирај';

  @override
  String get close => 'Затвори';

  @override
  String get timezonePageTitle => 'Изберете временска зона';

  @override
  String get timezoneLocationLabel => 'Локација';

  @override
  String get timezoneTimezoneLabel => 'Временска зона';

  @override
  String get keyboardTitle => 'Распоред на тастатура';

  @override
  String get keyboardHeader => 'Изберете распоред на тастатура';

  @override
  String get keyboardTestHint =>
      'Пишувајте тука за да ја испробате тастатурата';

  @override
  String get keyboardDetectTitle => 'Откриј распоред на тастатура';

  @override
  String get keyboardDetectButton => 'Откриј';

  @override
  String get keyboardVariantLabel => 'Изберете варијанта на тастатура:';

  @override
  String get keyboardPressKeyLabel => 'Притиснете едно од следниве копчиња:';

  @override
  String get keyboardKeyPresentLabel =>
      'Дали следново копче постои на вашата тастатура?';

  @override
  String get themePageTitle => 'Изберете тема';

  @override
  String get themePageHeader =>
      'Ова секогаш можете да го промените подоцна во поставките за изглед.';

  @override
  String get themeDark => 'Темна';

  @override
  String get themeLight => 'Светла';

  @override
  String localePageTitle(String DISTRO) {
    return 'Добредојдовте во $DISTRO';
  }

  @override
  String get localeHeader => 'Изберете јазик:';

  @override
  String get identityPageTitle => 'Создајте сметка';

  @override
  String get identityAutoLogin => 'Најави се автоматски';

  @override
  String get identityRequirePassword => 'Барај лозинка за најавување';

  @override
  String get identityRealNameLabel => 'Вашето име';

  @override
  String get identityRealNameRequired => 'Името е задолжително';

  @override
  String get identityRealNameTooLong => 'Тоа име е предолго.';

  @override
  String get identityInvalidRealName => 'Името е неважечко';

  @override
  String get identityHostnameLabel => 'Име на компјутерот';

  @override
  String get identityHostnameInfo =>
      'Името што го користи кога комуницира со други компјутери.';

  @override
  String get identityHostnameRequired => 'Името на компјутерот е задолжително';

  @override
  String get identityHostnameTooLong => 'Тоа име на компјутер е предолго.';

  @override
  String get identityInvalidHostname => 'Името на компјутерот е неважечко';

  @override
  String get identityUsernameLabel => 'Корисничко име';

  @override
  String get identityUsernameRequired => 'Корисничкото име е задолжително';

  @override
  String get identityInvalidUsername =>
      'Корисничкото име е неважечко: мора да почнува со мала буква и може да содржи само мали букви, цифри, цртички и долни црти.';

  @override
  String get identityUsernameInUse => 'Тоа корисничко име веќе постои.';

  @override
  String get identityUsernameSystemReserved =>
      'Тоа име е резервирано за системот.';

  @override
  String get identityUsernameTooLong => 'Тоа име е предолго.';

  @override
  String get identityUsernameInvalidChars => 'Тоа име содржи неважечки знаци.';

  @override
  String get identityPasswordLabel => 'Лозинка';

  @override
  String get identityPasswordRequired => 'Лозинката е задолжителна';

  @override
  String get identityConfirmPasswordLabel => 'Потврда на лозинка';

  @override
  String get identityPasswordMismatch => 'Лозинките не се совпаѓаат';

  @override
  String get identityPasswordShow => 'Прикажи';

  @override
  String get identityPasswordHide => 'Скриј';

  @override
  String get identityActiveDirectoryOption => 'Користи Active Directory';

  @override
  String get identityActiveDirectoryInfo =>
      'Доменот и другите детали ќе ги внесете во следниот чекор.';

  @override
  String get activeDirectoryTitle => 'Најава во Active Directory';

  @override
  String get activeDirectoryHeader => 'Да се најавите во Active Directory?';

  @override
  String activeDirectoryInfo(String DISTRO) {
    return '$DISTRO е создаден за беспрекорна интеграција со Active Directory за полесна администрација.';
  }

  @override
  String get activeDirectoryTestConnection => 'Тестирај ја врската со доменот';

  @override
  String get activeDirectoryDomainLabel => 'Домен';

  @override
  String get activeDirectoryDomainEmpty => 'Задолжително';

  @override
  String get activeDirectoryDomainTooLong => 'Предолго';

  @override
  String get activeDirectoryDomainInvalidChars => 'Неважечки знаци';

  @override
  String get activeDirectoryDomainStartDot => 'Почнува со точка (.)';

  @override
  String get activeDirectoryDomainEndDot => 'Завршува со точка (.)';

  @override
  String get activeDirectoryDomainStartHyphen => 'Почнува со цртичка (-)';

  @override
  String get activeDirectoryDomainEndHyphen => 'Завршува со цртичка (-)';

  @override
  String get activeDirectoryDomainMultipleDots =>
      'Содржи повеќе последователни точки (..)';

  @override
  String get activeDirectoryDomainNotFound => 'Доменот не е пронајден';

  @override
  String get activeDirectoryAdminLabel =>
      'Корисник за приклучување кон доменот';

  @override
  String get activeDirectoryAdminEmpty => 'Задолжително';

  @override
  String get activeDirectoryAdminInvalidChars => 'Неважечки знаци';

  @override
  String get activeDirectoryPasswordLabel => 'Лозинка';

  @override
  String get activeDirectoryPasswordEmpty => 'Задолжително';

  @override
  String get activeDirectoryErrorTitle =>
      'Грешка при конфигурирањето на врската со Active Directory';

  @override
  String get activeDirectoryErrorMessage =>
      'За жал, Active Directory не може да се постави во моментов. Кога системот ќе проработи, посетете ја <a href=\"https://help.ubuntu.com/activedirectory\">help.ubuntu.com/activedirectory</a> за помош.';

  @override
  String get networkPageTitle => 'Интернет врска';

  @override
  String get networkPageHeader => 'Поврзете се на интернет';

  @override
  String get networkPageBody =>
      'Интернет врската ќе ја подобри инсталацијата со проверка на компатибилноста и дополнителни софтверски пакети.';

  @override
  String get networkWiredOption => 'Користи жична врска';

  @override
  String get networkWiredNone => 'Не е откриена жична врска';

  @override
  String get networkWiredOff => 'Жичната врска е исклучена';

  @override
  String get networkWiredDisabled =>
      'За да користите Ethernet на овој компјутер, мора да биде вклучена жична врска';

  @override
  String get networkWiredEnable => 'Вклучи жична врска';

  @override
  String get networkWifiOption => 'Поврзи се на Wi-Fi мрежа';

  @override
  String get networkWifiOff => 'Безжичната мрежа е исклучена';

  @override
  String get networkWifiNone => 'Не се откриени Wi-Fi уреди';

  @override
  String get networkWifiDisabled =>
      'За да користите Wi-Fi на овој компјутер, мора да биде вклучена безжичната мрежа';

  @override
  String get networkWifiEnable => 'Вклучи Wi-Fi';

  @override
  String get networkHiddenWifiOption => 'Поврзи се на скриена Wi-Fi мрежа';

  @override
  String get networkHiddenWifiNameLabel => 'Име на мрежата';

  @override
  String get networkHiddenWifiNameRequired => 'Името на мрежата е задолжително';

  @override
  String get networkNoneOption => 'Не поврзувај се на интернет';

  @override
  String get eulaPageTitle => 'Договор за лиценца';

  @override
  String get eulaReviewTerms => 'Прегледај ги условите на лиценцата';

  @override
  String get eulaReadAndAcceptTerms =>
      'За да продолжите со поставувањето на овој компјутер, мора да ги прочитате и прифатите условите на договорот за лиценца.';

  @override
  String get eulaAcceptTerms => 'Ги прочитав и ги прифаќам овие услови';

  @override
  String get successIconSemanticLabel => 'Успешно';

  @override
  String get closeIconSemanticLabel => 'Затвори';

  @override
  String get maximizeIconSemanticLabel => 'Максимизирај';

  @override
  String get minimizeIconSemanticLabel => 'Минимизирај';

  @override
  String get expandIconSemanticLabel => 'Прошири';

  @override
  String get collapseIconSemanticLabel => 'Собери';

  @override
  String get networkWifiSignalNone => 'Нема сигнал';

  @override
  String get networkWifiSignalWeak => 'Слаб сигнал';

  @override
  String get networkWifiSignalOk => 'Задоволителен сигнал';

  @override
  String get networkWifiSignalGood => 'Добар сигнал';

  @override
  String get networkWifiSignalExcellent => 'Одличен сигнал';

  @override
  String get networkWifiOpenNetwork => 'Отворена мрежа';

  @override
  String get networkWifiSecureNetwork => 'Заштитена мрежа';

  @override
  String get networkWifiConnecting => 'Се поврзувам…';

  @override
  String get networkWifiConnected => 'Поврзано';

  @override
  String get logViewSemanticLabel => 'Дневник';
}
