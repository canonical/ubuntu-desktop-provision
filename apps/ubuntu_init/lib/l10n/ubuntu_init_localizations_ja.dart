// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_init_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class UbuntuInitLocalizationsJa extends UbuntuInitLocalizations {
  UbuntuInitLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String welcomePageHeader(String distro) {
    return '$distro へようこそ';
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
  String get telemetryPageTitle => '情報収集';

  @override
  String telemetryHeader(String distro) {
    return '$distro の改善を手助けする';
  }

  @override
  String telemetryDescription(String distro) {
    return 'システムデータを共有してもらえると、$distro の改善に役立てます。マシンのモデル、インストールしたソフトウェアとタイムゾーンから取得した場所が含まれます。';
  }

  @override
  String telemetryLabelOn(String distro) {
    return '$distro チームへシステムデータを共有する';
  }

  @override
  String get telemetryLabelOff => 'システムデータを共有しません';

  @override
  String get telemetryReportLabel => '最初のレポートを表示';

  @override
  String get telemetryReportTitle => '報告内容の詳細';

  @override
  String get telemetryLegalLabel => '法律上の通知';

  @override
  String get telemetryCollectError => 'テレメトリーデータの収集に失敗';

  @override
  String get privacyPageTitle => '位置情報サービス';

  @override
  String get privacyLocationTitle => '位置情報サービスを有効にしますか？';

  @override
  String get privacyLocationSubtitle =>
      'アプリケーションに地理的な位置を知らせるようになります。\n設定でいつでも変更できます。';

  @override
  String get privacyLocationEnable => '位置情報サービス';

  @override
  String get privacyPolicyLink => 'データプライバシー';

  @override
  String ubuntuProMagicAttachInstructions(String url) {
    return '<a href=\"https://$url\">$url</a>のコードでアタッチ';
  }

  @override
  String get ubuntuProPageTitle => 'Ubuntu Pro';

  @override
  String get ubuntuProHeader => 'このマシンをアタッチ';

  @override
  String get ubuntuProOrAddTokenManually => 'またはトークンを手動で追加';

  @override
  String get ubuntuProTokenTextfieldHint => 'トークン';

  @override
  String get ubuntuProSubscriptionDescription =>
      'オープンソースソフトウェアのセキュリティのための最も包括的なサブスクリプション';

  @override
  String ubuntuProSubscriptionFreeForPersonalUse(String url) {
    return '個人利用の場合は常に無料です。エンタープライズ向けは30日間無料体験です。<a href=\"https://$url\">詳細</a>';
  }

  @override
  String get ubuntuProTokenAttachButton => 'アタッチ';

  @override
  String get ubuntuProTokenAttachError => '無効なトークン';

  @override
  String get ubuntuProTokenAttachSucess => '有効なトークン';

  @override
  String get ubuntuProTokenAttachErrorVariant => '無効なトークンです。再度入力してください';

  @override
  String get ubuntuProOnBoardingSkipForNow => '今はスキップ';

  @override
  String get ubuntuProOnBoardingSkipForNowDescription =>
      '「ソフトウェアとアップデート」からいつでもUbuntu Proを有効にできます。';

  @override
  String get ubuntuProOnBoardingEnableUbuntuPro => 'Ubuntu Proを有効化';

  @override
  String get ubuntuProOnBoardingEnableUbuntuProDescription =>
      '2023年まで幅広いパッケージのセキュリティアップデートを取得できるUbuntu Proサブスクリプションにアタッチします。';

  @override
  String get ubuntuProSucessAttachHeader => 'このマシンでUbuntu Proを有効にしました';

  @override
  String get ubuntuProSucessAttachDescription =>
      '「ソフトウェアとアップデート」アプリでProサービスを設定できます。';

  @override
  String get successIconSemanticLabel => '成功';

  @override
  String get closeIconSemanticLabel => '閉じる';

  @override
  String get maximizeIconSemanticLabel => '最大化';

  @override
  String get minimizeIconSemanticLabel => '最小化';
}
