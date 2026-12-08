// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class UbuntuInitLocalizationsKa extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'მოგესალმებათ $distro';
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
  String get telemetryPageTitle => 'ტელემეტრია';

  @override
  String telemetryHeader(String distro) {
    return 'დაგვეხმარეთ $distro-ის გაუმჯობესებაში';
  }

  @override
  String telemetryDescription(String distro) {
    return 'დაგვეხმარეთ, $distro უკეთესი გავხადოთ, თქვენი სისტემის მონაცემების გაზიარებით. ეს შეიცავს ისეთ მონაცემებს, როგორიცაა თქვენი მანქანის მოდელი, დაყენებული პროგრამები და მდებარეობა, რომელიც დროის სარტყლისთვის აირჩიეთ.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'დიახ, გავაზიარებ სისტემის მონაცემებს $distro-ის გუნდთან';
  }

  @override
  String get telemetryLabelOff => 'არა, არ გავაზიარებ სისტემის მონაცემებს';

  @override
  String get telemetryReportLabel => 'პირველი ანგარიშის ჩვენება';

  @override
  String get telemetryReportTitle => 'ანგარიშის დეტალები';

  @override
  String get telemetryLegalLabel => 'იურიდიული გაფრთხილება';

  @override
  String get telemetryCollectError =>
      'ტელემეტრიის მონაცემების შეგროვება ჩავარდა';

  @override
  String get privacyPageTitle => 'მდებარეობის სერვისები';

  @override
  String get privacyLocationTitle => 'ჩავრთო მდებარეობის სერვისები?';

  @override
  String get privacyLocationSubtitle =>
      'მიეცით აპლიკაციას ნება, თქვენი გეოგრაფიული მდებარეობა გაიგოს.\nამის შეცვლა ნებისმიერ დროს შეგიძლიათ სისტემის მორგების ფანჯარაში.';

  @override
  String get privacyLocationEnable => 'მდებარეობის სერვისები';

  @override
  String get privacyPolicyLink => 'მონაცემების კონფიდენციალობა';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'მიაბით ჯადოსნურად ამ კოდით მისამართზე <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'ამ მანქანის მიმაგრება';

  @override
  String get ubuntuProOrAddTokenManually => 'ან დაამატეთ ტოკენი ხელით';

  @override
  String get ubuntuProTokenTextfieldHint => 'ტოკენი';

  @override
  String get ubuntuProSubscriptionDescription =>
      'მიიღეთ შესაბამისი გამოწერა ღია კოდის პროგრამების უსაფრთხოებისთვის';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'ყოველთვის უფასო პირადი მოხმარებისთვის. 30-დღიანი გამოსაცდელი პერიოდი საწარმოებისთვის. <a href=\"https://$url\">გაიგეთ მეტი</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'მიმაგრება';

  @override
  String get ubuntuProTokenAttachError => 'არასწორი ტოკენი';

  @override
  String get ubuntuProTokenAttachSucess => 'სწორი ტოკენი';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'არასწორი ტოკენი. თავიდან სცადეთ';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'ახლა გამოტოვება';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Ubuntu Pro-ის ჩართვა ყოველთვის შეგიძლიათ მოგვიანებით, პროგრამებისა და განახლებების აპლიკაციიდან.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Ubuntu Pro-ის ჩართვა';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'მიამაგრეთ ამ მანქანას Ubuntu Pro-ის გამოწერა, რომ უსაფრთხოდ განაახლოთ უფრო მეტი პროგრამა, 2032-მდე.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro ახლა ჩართულია ამ მანქანაზე';

  @override
  String get ubuntuProSucessAttachDescription =>
      'თქვენი Pro-ის სერვისების მართვა პროგრამებისა და განახლებების აპლიკაციაში შეგიძლიათ.';

  @override
  String get successIconSemanticLabel => 'წარმატება';

  @override
  String get closeIconSemanticLabel => 'დახურვა';

  @override
  String get maximizeIconSemanticLabel => 'გაშლა მთელ ეკრანზე';

  @override
  String get minimizeIconSemanticLabel => 'ჩაკეცვა';
}
