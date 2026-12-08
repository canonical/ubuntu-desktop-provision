// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Irish (`ga`).
class UbuntuInitLocalizationsGa extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsGa([String locale = 'ga']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Fáilte go dtí $distro';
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
  String get telemetryPageTitle => 'teiliméadracht';

  @override
  String telemetryHeader(String distro) {
    return 'Cabhraigh le $distro a fheabhsú';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Cabhraigh linn $distro a fheabhsú trí shonraí do chórais a roinnt linn. Áiríonn sé seo rudaí cosúil le do mhúnla meaisín, bogearraí suiteáilte agus an suíomh a roghnaigh tú le do chrios ama.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Sea, roinn sonraí córais leis an bhfoireann $distro';
  }

  @override
  String get telemetryLabelOff => 'Ní hea, ná roinn sonraí córais';

  @override
  String get telemetryReportLabel => 'Taispeáin an chéad tuairisc';

  @override
  String get telemetryReportTitle => 'Sonraí tuairiscithe';

  @override
  String get telemetryLegalLabel => 'Fógra dlíthiúil';

  @override
  String get telemetryCollectError => 'Theip ar bhailiú sonraí teiliméadrachta';

  @override
  String get privacyPageTitle => 'Seirbhísí suímh';

  @override
  String get privacyLocationTitle => 'Cumasaigh seirbhísí suímh?';

  @override
  String get privacyLocationSubtitle =>
      'Cuir do shuíomh geografach in iúl d’fheidhmchláir.\nIs féidir leat é seo a athrú am ar bith i Socruithe an Chórais.';

  @override
  String get privacyLocationEnable => 'Seirbhísí suímh';

  @override
  String get privacyPolicyLink => 'Príobháideacht Sonraí';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Ceangail draíocht leis an gcód seo ag <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Ceangail an meaisín seo';

  @override
  String get ubuntuProOrAddTokenManually =>
      'nó cuir comhartha isteach de láimh';

  @override
  String get ubuntuProTokenTextfieldHint => 'Comhartha';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Faigh an síntiús is cuimsithí le haghaidh slándáil bogearraí foinse oscailte';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'I gcónaí saor in aisce le haghaidh úsáide pearsanta. Triail 30-lá d’fhiontair. <a href=\"https://$url\">Foghlaim tuilleadh</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Ceangail';

  @override
  String get ubuntuProTokenAttachError => 'Comhartha neamhbhailí';

  @override
  String get ubuntuProTokenAttachSucess => 'Comhartha bailí';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Comhartha neamhbhailí, bain triail eile as';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Scipeáil go fóill';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Is féidir leat Ubuntu Pro a chumasú i gcónaí níos déanaí tríd an bhfeidhmchlár Bogearraí & Nuashonruithe.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Cumasaigh Ubuntu Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Ceangail an meaisín seo le síntiús Ubuntu Pro le haghaidh nuashonruithe slándála ar raon níos leithne pacáistí, go dtí 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Tá Ubuntu Pro cumasaithe sa mheaisín seo anois';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Is féidir leat do sheirbhísí Pro a bhainistiú san fheidhmchlár Bogearraí & Nuashonruithe.';

  @override
  String get successIconSemanticLabel => 'Rath';

  @override
  String get closeIconSemanticLabel => 'Dún';

  @override
  String get maximizeIconSemanticLabel => 'Uasmhéadaigh';

  @override
  String get minimizeIconSemanticLabel => 'Íoslaghdaigh';
}
