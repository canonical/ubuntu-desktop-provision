// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class UbuntuInitLocalizationsFa extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'به $distro‌ خوش آمدید';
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
  String get telemetryPageTitle => 'گزارش از دور';

  @override
  String telemetryHeader(String distro) {
    return 'کمک به بهبود $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'کمک در بهبود $distro با هم‌رسانی داده‌های سامانه‌تان. این داده‌ها شامل چیزهایی چون مدل دستگاهتان، نرم‌افزارهای نصب شده و مکانی که برای منطقهٔ زمانیتان گزیده‌اید هستند.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'بله. داده‌ها با گروه $distro هم‌رسانی شوند';
  }

  @override
  String get telemetryLabelOff => 'نه. داده‌های سامانه هم‌رسانی نشوند';

  @override
  String get telemetryReportLabel => 'نمایش نخستین گزارش';

  @override
  String get telemetryReportTitle => 'جزییات گزارش';

  @override
  String get telemetryLegalLabel => 'یادداشت حقوقی';

  @override
  String get telemetryCollectError => 'شکست در جمع‌آوری داده‌های دورسنجی';

  @override
  String get privacyPageTitle => 'خدمات مکانی';

  @override
  String get privacyLocationTitle => 'به کار انداختن خدمات مکانی؟';

  @override
  String get privacyLocationSubtitle =>
      'می‌گذارد برنامه‌ها مکان جغرافیاییتان را بدانند.\nمی‌توانید هر زماندر تنظیمات سامانه تغییرش دهید.';

  @override
  String get privacyLocationEnable => 'خدمات مکانی';

  @override
  String get privacyPolicyLink => 'محرمانگی داده‌ها';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'پیوستن جادویی با این کد در <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'اوبونتوی حرفه‌ای';

  @override
  String get ubuntuProHeader => 'پیوستن این دستگاه';

  @override
  String get ubuntuProOrAddTokenManually => 'یا افزودن دستی ژتون';

  @override
  String get ubuntuProTokenTextfieldHint => 'ژتون';

  @override
  String get ubuntuProSubscriptionDescription =>
      'گرفتن جامع‌ترین اشتراک امنیتی نرم‌افزارهای آزاد';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'همواره رایگان برای استفادهٔ شخصی. آزمایش ۳۰ روزه برای کسب‌وکارها. <a href=\"https://$url\">بیش‌تر بدانید</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'پیوست';

  @override
  String get ubuntuProTokenAttachError => 'ژتون نامعتبر';

  @override
  String get ubuntuProTokenAttachSucess => 'ژتون معتبر';

  @override
  String get ubuntuProTokenAttachErrorVariant => 'ژتون نامعتبر. تلاش دوباره';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'فعلاً پریده شود';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'همواره می‌توانید اوبونتوی حرفه‌ای را در برنامهٔ نرم‌افزارها و به‌روز رسانی‌ها به کار بیندازید.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro =>
      'به کار انداختن اوبونتوی حرفه‌ای';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'وصل کردن این دستگاه به اشتراک اوبونتوی حرفه‌ای برای به‌روز رسانی‌های امنیتی روی بازهٔ وسیعی از بسته‌ها تا ۲۰۳۲.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'اوبونتوی حرفه‌ای اکنون روی این دستگاه به کار افتاده';

  @override
  String get ubuntuProSucessAttachDescription =>
      'می‌توانید خدمات حرفه‌ایتان را در برنامهٔ نرم‌افزارها و به‌روز رسانی‌ها مدیریت کنید.';

  @override
  String get successIconSemanticLabel => 'موفّقیت';

  @override
  String get closeIconSemanticLabel => 'بستن';

  @override
  String get maximizeIconSemanticLabel => 'بیشینه';

  @override
  String get minimizeIconSemanticLabel => 'کمینه';
}
