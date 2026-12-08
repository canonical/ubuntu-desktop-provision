// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class UbuntuInitLocalizationsEl extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return 'Καλώς ορίσατε στο $distro';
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
  String get telemetryPageTitle => 'Τηλεμετρία';

  @override
  String telemetryHeader(String distro) {
    return 'Βοηθήστε στη βελτίωση του $distro';
  }

  @override
  String telemetryDescription(String distro) {
    return 'Βοηθήστε μας να βελτιώσουμε το $distro μοιραζόμενοι μαζί μας τα δεδομένα του συστήματός σας. Αυτά περιλαμβάνουν στοιχεία όπως το μοντέλο του υπολογιστή σας, το εγκατεστημένο λογισμικό και την τοποθεσία που επιλέξατε για τη ζώνη ώρας σας.';
  }

  @override
  String telemetryLabelOn(String distro) {
    return 'Ναι, κοινοποίηση δεδομένων συστήματος στην ομάδα του $distro';
  }

  @override
  String get telemetryLabelOff =>
      'Όχι, να μη γίνει κοινοποίηση δεδομένων συστήματος';

  @override
  String get telemetryReportLabel => 'Εμφάνιση της πρώτης αναφοράς';

  @override
  String get telemetryReportTitle => 'Λεπτομέρειες αναφοράς';

  @override
  String get telemetryLegalLabel => 'Νομική σημείωση';

  @override
  String get telemetryCollectError => 'Αποτυχία συλλογής δεδομένων τηλεμετρίας';

  @override
  String get privacyPageTitle => 'Υπηρεσίες τοποθεσίας';

  @override
  String get privacyLocationTitle => 'Ενεργοποίηση υπηρεσιών τοποθεσίας;';

  @override
  String get privacyLocationSubtitle =>
      'Επιτρέψτε στις εφαρμογές να γνωρίζουν τη γεωγραφική σας τοποθεσία.\nΜπορείτε να το αλλάξετε αυτό ανά πάσα στιγμή στις Ρυθμίσεις συστήματος.';

  @override
  String get privacyLocationEnable => 'Υπηρεσίες τοποθεσίας';

  @override
  String get privacyPolicyLink => 'Προστασία προσωπικών δεδομένων';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return 'Μαγική σύνδεση με αυτόν τον κώδικα στο <a href=\"https://$url\">$url</a>';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'Σύνδεση αυτού του μηχανήματος';

  @override
  String get ubuntuProOrAddTokenManually =>
      'ή προσθέστε ένα διακριτικό (token) μη αυτόματα';

  @override
  String get ubuntuProTokenTextfieldHint => 'Διακριτικό';

  @override
  String get ubuntuProSubscriptionDescription =>
      'Αποκτήστε την πιο ολοκληρωμένη συνδρομή για την ασφάλεια λογισμικού ανοιχτού κώδικα';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return 'Πάντα δωρεάν για προσωπική χρήση. Δοκιμαστική περίοδος 30 ημερών για επιχειρήσεις. <a href=\"https://$url\">Μάθετε περισσότερα</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'Σύνδεση';

  @override
  String get ubuntuProTokenAttachError => 'Μη έγκυρο διακριτικό';

  @override
  String get ubuntuProTokenAttachSucess => 'Έγκυρο διακριτικό';

  @override
  String get ubuntuProTokenAttachErrorVariant =>
      'Μη έγκυρο διακριτικό, προσπαθήστε ξανά';

  @override
  String get ubuntuProOnBoardingSkipForNow => 'Παράλειψη για τώρα';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      'Μπορείτε πάντα να ενεργοποιήσετε το Ubuntu-Pro αργότερα στην εφαρμογή «Λογισμικό και Ενημερώσεις».';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro =>
      'Ενεργοποίηση του Ubuntu-Pro';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      'Συνδέστε αυτό το μηχάνημα σε μια συνδρομή Ubuntu Pro για ενημερώσεις ασφαλείας σε ένα ευρύτερο φάσμα πακέτων, έως το 2032.';

  @override
  String get ubuntuProSucessAttachHeader =>
      'Ubuntu Pro είναι τώρα ενεργοποιημένο σε αυτό το μηχάνημα';

  @override
  String get ubuntuProSucessAttachDescription =>
      'Μπορείτε να κάνετε διαχείριση της Pro υπηρεσίας στην εφαρμογή «Λογισμικό και Ενημερώσεις».';

  @override
  String get successIconSemanticLabel => 'Επιτυχία';

  @override
  String get closeIconSemanticLabel => 'Κλείσιμο';

  @override
  String get maximizeIconSemanticLabel => 'Μεγιστοποίηση';

  @override
  String get minimizeIconSemanticLabel => 'Ελαχιστοποίηση';
}
