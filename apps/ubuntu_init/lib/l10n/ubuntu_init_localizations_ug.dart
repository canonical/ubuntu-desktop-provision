// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uighur Uyghur (`ug`).
class UbuntuInitLocalizationsUg extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsUg([String locale = 'ug']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return '$distro غا خۇش كەلدىڭىز';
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
  String get telemetryPageTitle => 'ئۇچۇر توپلاش';

  @override
  String telemetryHeader(String distro) {
    return '$distro نى ياخشىلاشقا ياردەم';
  }

  @override
  String telemetryDescription(String distro) {
    return 'سىستېما سانلىق مەلۇماتلىرىڭىزنى بىز بىلەن ئورتاقلىشىش ئارقىلىق $distro نى ياخشىلاشقا ياردەملىشىڭ. بۇ ماشىنىڭىزنىڭ تىپى، ئورنىتىلغان يۇمشاق دېتال ۋە سىز ۋاقىت رايونىنى تاللىغان ئورۇنغا ئوخشاش نەرسىلەرنى ئۆز ئىچىگە ئالىدۇ.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'ھەئە، سىستېما سانلىق مەلۇماتىنى $distro قوشۇنىدىكىلەرگە ھەمبەھىرلە';
  }

  @override
  String get telemetryLabelOff => 'ياق، سىستېما سانلىق مەلۇماتىنى ھەمبەھىرلىمە';

  @override
  String get telemetryReportLabel => 'تۇنجى دوكلاتنى كۆرسەت';

  @override
  String get telemetryReportTitle => 'دوكلات تەپسىلاتى';

  @override
  String get telemetryLegalLabel => 'قانۇنىي ئۇقتۇرۇش';

  @override
  String get telemetryCollectError => 'يىراقتىن ئۇچۇر توپلىيالمىدى';

  @override
  String get privacyPageTitle => 'ئورۇن مۇلازىمىتى';

  @override
  String get privacyLocationTitle => 'ئورۇن ئۇچۇرى مۇلازىمىتىنى قوزغىتامدۇ؟';

  @override
  String get privacyLocationSubtitle =>
      'ئەپنىڭ جۇغراپىيەلىك ئورۇن ئۇچۇرىڭىزنى بىلىشىگە يول قويىدۇ.\nبۇنى خالىغان ۋاقىتتا سىستېما تەڭشەكتىن ئۆزگەرتەلەيسىز.';

  @override
  String get privacyLocationEnable => 'ئورۇن مۇلازىمىتى';

  @override
  String get privacyPolicyLink => 'سانلىق مەلۇمات شەخسىيىتى';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return '<a href=\"https://$url\">$url</a> دا بۇ كودنى ئىشلىتىپ سىستېمىنى Ubuntu Pro بىلەن باغلىيالايدۇ';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'بۇ ماشىنىغا باغلا';

  @override
  String get ubuntuProOrAddTokenManually => 'ياكى پەرمان تاختىسىنى قولدا قوشۇڭ';

  @override
  String get ubuntuProTokenTextfieldHint => 'پەرمان تاختا';

  @override
  String get ubuntuProSubscriptionDescription =>
      'ئوچۇق كودلۇق يۇمشاق دېتال بىخەتەرلىكى ئائىت كەڭ دائىرىدىكى قوللاشقا ئېرىشىدۇ';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'شەخسىي ئىشلەتكۈچىلەر ئۈچۈن ھەمىشە ھەقسىز. كارخانا 30 كۈن ھەقسىز ئىشلىتەلەيدۇ. <a href=\"https://$url\">مول بىلىم</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'باغلا';

  @override
  String get ubuntuProTokenAttachError => 'ئىناۋەتسىز پەرمان تاختا';

  @override
  String get ubuntuProTokenAttachSucess => 'ئىناۋەتلىك پەرمان تاختا';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'ئىناۋەتسىز پەرمان تاختا، قايتا سىناڭ';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'ھازىرچە ئاتلا';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'سىز كېيىن يۇمشاق دېتال ۋە ئەپ يېڭىلانمىدىن Ubuntu Pro نى قوزغىتالايسىز.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Ubuntu Pro نى قوزغات';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'بۇ كومپيۇتېرنى Ubuntu Pro غا باغلاپ، كەڭ دائىرىدىكى يۇمشاق دېتال بوغچىسىنىڭ بىخەتەرلىك يېڭىلىنىشىغا 2032-يىلىغىچە ئېرىشەلەيسىز.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'ھازىر بۇ كومپيۇتېردا Ubuntu Pro قوزغىتىلدى';

  @override
  String get ubuntuProSucessAttachDescription =>
      'يۇمشاق دېتال ۋە ئەپ يېڭىلانمىدىن Ubuntu Pro قوللاش مۇلازىمىتىنى باشقۇرالايسىز.';

  @override
  String get successIconSemanticLabel => 'مۇۋەپپەقىيەتلىك';

  @override
  String get closeIconSemanticLabel => 'ياپ';

  @override
  String get maximizeIconSemanticLabel => 'چوڭايت';

  @override
  String get minimizeIconSemanticLabel => 'كىچىكلەت';
}
