// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_provision_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class UbuntuProvisionLocalizationsAz extends UbuntuProvisionLocalizations {
  UbuntuProvisionLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get accessibilityPageTitle => 'Əlçatanlıq';

  @override
  String accessibilityPageHeader(String DISTRO) {
    return '$DISTRO daxilində əlçatımlılıq';
  }

  @override
  String accessibilityPageBody(String DISTRO) {
    return 'Quraşdırmazdan əvvəl $DISTRO cihazını ehtiyaclarınıza uyğunlaşdırın. Onları daha sonra Ayarlar tətbiqində dəyişə bilərsiniz.';
  }

  @override
  String get accessibilitySeeingLabel => 'Görmə';

  @override
  String get accessibilityHearingLabel => 'Eşitmə';

  @override
  String get accessibilityTypingLabel => 'Yazma';

  @override
  String get accessibilityPointingLabel => 'Tuşlama və klikləmə';

  @override
  String get accessibilityZoomLabel => 'Miqyas';

  @override
  String get accessibilityHighContrastLabel => 'Yüksək kontrast';

  @override
  String get accessibilityLargeTextLabel => 'Böyük mətn';

  @override
  String get accessibilityReduceAnimationLabel => 'Animasiyanı azalt';

  @override
  String get accessibilityScreenReaderLabel => 'Ekran oxuyucu';

  @override
  String get accessibilityVisualAlertsLabel => 'Vizual siqnallar';

  @override
  String get accessibilityStickKeysLabel => 'Yapışqan düymələr';

  @override
  String get accessibilitySlowKeysLabel => 'Yavaş düymələr';

  @override
  String get accessibilityMouseKeysLabel => 'Siçan düymələri';

  @override
  String get accessibilityDesktopZoomLabel => 'Masaüstü miqyaslanması';

  @override
  String get errorPageTitle => 'Nəsə düz getmədi';

  @override
  String get errorPageUnexpected =>
      'Üzr istəyirik, lakin xətanın nə olduğunu bilmirik. Kompüterinizi yenidən başladaraq quraşdırma prosesini yenidən başlada bilərsiniz. Həmçinin <a>problemi bildirə</a> bilərsiniz.';

  @override
  String errorPageUbuntuBug(String SNAP) {
    return 'Müvafiq sazlama məlumatları daxil olmaqla avtomatlaşdırılmış xəta hesabatı göndərmək üçün terminalda və ya əmr konsolundan (Alt+F2) <pre>sudo ubuntu-bug $SNAP</pre> əmrini icra edin.';
  }

  @override
  String get errorPageShowLog => 'Jurnal qeydini göstər';

  @override
  String get errorPageHideLog => 'Jurnal qeydini gizlə';

  @override
  String get errorPageTechnicalDetails => 'Texniki təfərrüatlar';

  @override
  String get restart => 'Yenidən başlat';

  @override
  String get close => 'Bağla';

  @override
  String get timezonePageTitle => 'Saat qurşağınızı seçin';

  @override
  String get timezoneLocationLabel => 'Məkan';

  @override
  String get timezoneTimezoneLabel => 'Saat qurşağı';

  @override
  String get keyboardTitle => 'Klaviatura düzümü';

  @override
  String get keyboardHeader => 'Klaviatura düzümünüzü seçin';

  @override
  String get keyboardTestHint => 'Klaviaturanızı yoxlamaq üçün bura yazın';

  @override
  String get keyboardDetectTitle => 'Klaviatura düzümünü müəyyən et';

  @override
  String get keyboardDetectButton => 'Müəyyən et';

  @override
  String get keyboardVariantLabel => 'Klaviatura növünüzü seçin:';

  @override
  String get keyboardPressKeyLabel => 'Aşağıdakı düymələrdən birini sıxın:';

  @override
  String get keyboardKeyPresentLabel =>
      'Aşağıdakı düymə klaviaturanızda mövcuddur?';

  @override
  String get themePageTitle => 'Mövzunuzu seçin';

  @override
  String get themePageHeader =>
      'Bunu daha sonra görünüş ayarlarında dəyişə bilərsiniz.';

  @override
  String get themeDark => 'Qaranlıq';

  @override
  String get themeLight => 'İşıqlı';

  @override
  String localePageTitle(String DISTRO) {
    return '$DISTRO versiyasına xoş gəldiniz';
  }

  @override
  String get localeHeader => 'Dilinizi seçin:';

  @override
  String get identityPageTitle => 'Hesabınızı yaradın';

  @override
  String get identityAutoLogin => 'Avtomatik giriş et';

  @override
  String get identityRequirePassword => 'Girişdə şifrəmi tələb et';

  @override
  String get identityRealNameLabel => 'Adınız';

  @override
  String get identityRealNameRequired => 'Ad tələb olunur';

  @override
  String get identityRealNameTooLong => 'Ad çox uzundur.';

  @override
  String get identityInvalidRealName => 'Ad etibarsızdır';

  @override
  String get identityHostnameLabel => 'Kompüterinizin adı';

  @override
  String get identityHostnameInfo =>
      'Digər kompüterlərlə danışarkən istifadə etdiyi ad.';

  @override
  String get identityHostnameRequired => 'Kompüter adı tələb olunur';

  @override
  String get identityHostnameTooLong => 'Bu kompüter adı çox uzundur.';

  @override
  String get identityInvalidHostname => 'Kompüter adı etibarsızdır';

  @override
  String get identityUsernameLabel => 'İstifadəçi adınız';

  @override
  String get identityUsernameRequired => 'İstifadəçi adı tələb olunur';

  @override
  String get identityInvalidUsername =>
      'İstifadəçi adı yanlışdır: kiçik hərflə başlamalıdır və yalnız kiçik hərflər, rəqəmlər, defislər və alt xəttdən ibarət ola bilər.';

  @override
  String get identityUsernameInUse => 'O istifadəçi adı artıq mövcuddur.';

  @override
  String get identityUsernameSystemReserved =>
      'Bu ad sistem istifadəsi üçün saxlanılır.';

  @override
  String get identityUsernameTooLong => 'Ad çox uzundur.';

  @override
  String get identityUsernameInvalidChars => 'Bu adda etibarsız simvollar var.';

  @override
  String get identityPasswordLabel => 'Şifrə';

  @override
  String get identityPasswordRequired => 'Şifrə tələb edilir';

  @override
  String get identityConfirmPasswordLabel => 'Şifrəni təsdiqlə';

  @override
  String get identityPasswordMismatch => 'Şifrələr eyni deyil';

  @override
  String get identityPasswordShow => 'Göstər';

  @override
  String get identityPasswordHide => 'Gizlə';

  @override
  String get identityActiveDirectoryOption => 'Active Directory istifadə et';

  @override
  String get identityActiveDirectoryInfo =>
      'Növbəti addımda domen və digər məlumatları daxil edəcəksiniz.';

  @override
  String get activeDirectoryTitle => 'Active Directory-yə giriş edin';

  @override
  String get activeDirectoryHeader => 'Active Directory-yə giriş edilsin?';

  @override
  String activeDirectoryInfo(String DISTRO) {
    return '$DISTRO daha asan idarəetmə üçün Aktiv Directory ilə problemsiz inteqrasiya üçün nəzərdə tutulub.';
  }

  @override
  String get activeDirectoryTestConnection => 'Domen bağlantısını test edin';

  @override
  String get activeDirectoryDomainLabel => 'Domen';

  @override
  String get activeDirectoryDomainEmpty => 'Tələb olunur';

  @override
  String get activeDirectoryDomainTooLong => 'Çox uzun';

  @override
  String get activeDirectoryDomainInvalidChars => 'Etibarsız simvollar';

  @override
  String get activeDirectoryDomainStartDot => 'Nöqtə (.) ilə başlayır';

  @override
  String get activeDirectoryDomainEndDot => 'Nöqtə (.) ilə bitir';

  @override
  String get activeDirectoryDomainStartHyphen => 'Tire (-) ilə başlayır';

  @override
  String get activeDirectoryDomainEndHyphen => 'Tire (-) ilə bitir';

  @override
  String get activeDirectoryDomainMultipleDots =>
      'Ardıcıl nöqtələr (..) ehtiva edir';

  @override
  String get activeDirectoryDomainNotFound => 'Domen tapılmadı';

  @override
  String get activeDirectoryAdminLabel => 'Domenə qoşulan istifadəçi';

  @override
  String get activeDirectoryAdminEmpty => 'Tələb olunur';

  @override
  String get activeDirectoryAdminInvalidChars => 'Etibarsız simvollar';

  @override
  String get activeDirectoryPasswordLabel => 'Şifrə';

  @override
  String get activeDirectoryPasswordEmpty => 'Tələb olunur';

  @override
  String get activeDirectoryErrorTitle =>
      'Active Directory ilə bağlantını konfiqurasiya edərkən xəta baş verdi';

  @override
  String get activeDirectoryErrorMessage =>
      'Üzr istəyirik, Active Directory hazırda quraşdırıla bilməz. Sisteminiz işə salındıqdan sonra yardım üçün <a href=\"https://help.ubuntu.com/activedirectory\">help.ubuntu.com/activedirectory</a> ünvanına daxil olun.';

  @override
  String get networkPageTitle => 'İnternet bağlantısı';

  @override
  String get networkPageHeader => 'İnternetə bağlan';

  @override
  String get networkPageBody =>
      'İnternet bağlantısı uyğunluq yoxlanışı və əlavə proqram paketləri ilə quraşdırmanı təkmilləşdirəcək.';

  @override
  String get networkWiredOption => 'Simli bağlantı istifadə et';

  @override
  String get networkWiredNone => 'Simli bağlantı müəyyən edilmədi';

  @override
  String get networkWiredOff => 'Simli bağlantı söndürülüb';

  @override
  String get networkWiredDisabled =>
      'Bu kompüterdə Ethernet istifadə etmək üçün simli bağlantı aktiv edilməlidir';

  @override
  String get networkWiredEnable => 'Simli bağlantını fəallaşdır';

  @override
  String get networkWifiOption => 'Wi-Fi şəbəkəsinə bağlan';

  @override
  String get networkWifiOff => 'Simsiz şəbəkə deaktiv edilib';

  @override
  String get networkWifiNone => 'Heç bir Wi-Fi qurğusu müəyyən edilmədi';

  @override
  String get networkWifiDisabled =>
      'Bu kompüterdə Wi-Fi istifadə etmək üçün simsiz şəbəkə aktiv edilməlidir';

  @override
  String get networkWifiEnable => 'Wi-Fi-ı fəallaşdır';

  @override
  String get networkHiddenWifiOption => 'Gizli Wi-Fi şəbəkəsinə qoşul';

  @override
  String get networkHiddenWifiNameLabel => 'Şəbəkə adı';

  @override
  String get networkHiddenWifiNameRequired => 'Şəbəkə adı tələb olunur';

  @override
  String get networkNoneOption => 'İnternetə bağlanma';

  @override
  String get eulaPageTitle => 'Lisenziya razılaşması';

  @override
  String get eulaReviewTerms => 'Lisenziya şərtlərini nəzərdən keçir';

  @override
  String get eulaReadAndAcceptTerms =>
      'Bu maşını quraşdırmağa davam etmək üçün lisenziya müqaviləsinin şərtlərini oxumalı və qəbul etməlisiniz.';

  @override
  String get eulaAcceptTerms => 'Bu şərtləri oxudum və qəbul edirəm';

  @override
  String get successIconSemanticLabel => 'Uğurlu';

  @override
  String get closeIconSemanticLabel => 'Bağla';

  @override
  String get maximizeIconSemanticLabel => 'Böyüt';

  @override
  String get minimizeIconSemanticLabel => 'Kiçilt';

  @override
  String get expandIconSemanticLabel => 'Genişləndir';

  @override
  String get collapseIconSemanticLabel => 'Yığ';

  @override
  String get networkWifiSignalNone => 'Siqnal yoxdur';

  @override
  String get networkWifiSignalWeak => 'Zəif siqnal';

  @override
  String get networkWifiSignalOk => 'Normal siqnal';

  @override
  String get networkWifiSignalGood => 'Yaxşı siqnal';

  @override
  String get networkWifiSignalExcellent => 'Əla siqnal';

  @override
  String get networkWifiOpenNetwork => 'Açıq şəbəkə';

  @override
  String get networkWifiSecureNetwork => 'Təhlükəsiz şəbəkə';

  @override
  String get networkWifiConnecting => 'Bağlanır…';

  @override
  String get networkWifiConnected => 'Bağlandı';

  @override
  String get logViewSemanticLabel => 'Jurnal qeydi';
}
