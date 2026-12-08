// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class UbuntuInitLocalizationsEt extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Tere tulemast, see on $distro';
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
  String get telemetryPageTitle => 'Telemeetria';

  @override
  String telemetryHeader(String distro) {
    return 'Aita meid $distro parandamisel';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Jagades meiega selle süsteemi andmeid, aita meid $distro parandamisel . Andmete hulgas on arvuti mudel, paigaldatud tarkvara ja asukoht, mille määrasid ajavööndi valimiseks.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Jah, jaga süsteemi andmeid $distro arendustiimiga';
  }

  @override
  String get telemetryLabelOff => 'Ei, ära jaga süsteemi andmeid';

  @override
  String get telemetryReportLabel => 'Näita esimesena saadetavat aruannet';

  @override
  String get telemetryReportTitle => 'Aruande üksikasjad';

  @override
  String get telemetryLegalLabel => 'Juriidiline märkus';

  @override
  String get telemetryCollectError =>
      'Telemeetriaandmete kogumine ei õnnestunud';

  @override
  String get privacyPageTitle => 'Asukohateenused';

  @override
  String get privacyLocationTitle => 'Kas lülitame asukohateenused sisse?';

  @override
  String get privacyLocationSubtitle =>
      'Sellega lubad rakendustel teada sinu geograafilist asukohta.\nSeda saad süsteemi seadistustest alati muuta.';

  @override
  String get privacyLocationEnable => 'Asukohateenused';

  @override
  String get privacyPolicyLink => 'Andmekaitse';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Liitu imeväel selle koodi abil aadressil <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Liida see arvuti või seade';

  @override
  String get ubuntuProOrAddTokenManually => 'või lisa ligipääsutunnus käsitsi';

  @override
  String get ubuntuProTokenTextfieldHint => 'Ligipääsutunnus';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Võta kasutusele kõige mitmekülgsem avatud lähtekoodiga tarkvara turvalahendus';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Alati tasuta erakasutuseks. 30-päevane prooviperiood ärikasutuseks. <a href=\"https://$url\">Vaata lisateavet</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Lisa';

  @override
  String get ubuntuProTokenAttachError => 'Vigane ligipääsutunnus';

  @override
  String get ubuntuProTokenAttachSucess => 'Kehtiv ligipääsutunnus';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Vigane ligipääsutunnus, proovi uuesti';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Jäta praegu vahele';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Hiljem saad sa alati Ubuntu Pro kasutusele võtta rakenduses „Tarkvara ja uuendused“.';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Võta Ubuntu Pro kasutusele';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Lisa see arvuti või seade Ubuntu Pro tellimusele, mis tagab paljude pakettide turvauuendused kuni 2032. aastani.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro on nüüd selles arvutis või seadmes kasutusel';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Sa võid hallata oma Ubuntu Pro teenuseid rakenduses „Tarkvara ja uuendused“.';

  @override
  String get successIconSemanticLabel => 'Õnnestus';

  @override
  String get closeIconSemanticLabel => 'Sulge';

  @override
  String get maximizeIconSemanticLabel => 'Maksimeeri';

  @override
  String get minimizeIconSemanticLabel => 'Minimeeri';
}
