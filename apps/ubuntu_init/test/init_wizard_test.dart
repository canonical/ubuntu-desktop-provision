import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:timezone_map/timezone_map.dart';
import 'package:ubuntu_init/app/init_step.dart';
import 'package:ubuntu_init/pages/error_page.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_placeholders.dart';
import 'package:ubuntu_init/ubuntu_init.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart' hide ErrorPage;
import 'package:ubuntu_service/ubuntu_service.dart';
import 'package:ubuntu_test/ubuntu_test.dart';
import 'package:ubuntu_utils/ubuntu_utils.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
import 'package:yaru/yaru.dart';
import 'package:yaru_test/yaru_test.dart';

// TODO: move to shared packages
import '../../../packages/ubuntu_provision/test/accessibility/test_accessibility.dart'
    hide MockThemeVariantService;
import '../../../packages/ubuntu_provision/test/identity/test_identity.dart'
    hide MockThemeVariantService;
import '../../../packages/ubuntu_provision/test/keyboard/test_keyboard.dart'
    hide MockThemeVariantService;
import '../../../packages/ubuntu_provision/test/locale/test_locale.dart'
    hide MockThemeVariantService;
import '../../../packages/ubuntu_provision/test/network/test_network.dart'
    hide MockThemeVariantService;
import '../../../packages/ubuntu_provision/test/timezone/test_timezone.dart'
    hide MockThemeVariantService;
import 'telemetry/test_telemetry.dart';
import 'ubuntu_pro/test_ubuntu_pro.dart';
import 'welcome/test_welcome.dart';

void main() {
  LiveTestWidgetsFlutterBinding.ensureInitialized();

  late MockAppearanceService appearanceService;

  setUp(() {
    YaruTestWindow.ensureInitialized(state: const YaruWindowState());
    setupMockPageConfig();
    appearanceService = MockAppearanceService();
    when(appearanceService.getAccent()).thenAnswer((_) async => null);
    when(appearanceService.getStyle())
        .thenAnswer((_) async => AppearanceStyle.defaultStyle);
    registerMockService<AppearanceService>(appearanceService);
    registerMockService<DisplayService>(FakeDisplayService());
    registerMockService<ThemeVariantService>(MockThemeVariantService());
  });

  testWidgets('init', (tester) async {
    final initModel = buildInitModel();
    const product = ProductInfo(name: 'Test OS', version: '1.2');
    final welcomeModel = buildWelcomeModel(productInfo: product);
    final localeModel = buildLocaleModel();
    final accessibilityModel = buildAccessibilityModel();
    final keyboardModel = buildKeyboardModel();
    final networkModel = buildNetworkModel();
    final ethernetModel = buildEthernetModel();
    final wifiModel = buildWifiModel();
    final hiddenWifiModel = buildHiddenWifiModel();
    final timezoneModel = buildTimezoneModel(
      selectedLocation: const GeoLocation(timezone: 'UTC'),
    );
    final identityModel = buildIdentityModel(isValid: true);
    final ubuntuProModel =
        buildUbuntuProModel(skipPro: false, isAttached: true);
    final telemetryModel = buildTelemetryModel();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          initModelProvider.overrideWith((_) => initModel),
          welcomeModel,
          localeModelProvider.overrideWith((_) => localeModel),
          accessibilityModelProvider.overrideWith((_) => accessibilityModel),
          keyboardModelProvider.overrideWith((_) => keyboardModel),
          networkModelProvider.overrideWith((_) => networkModel),
          ethernetModelProvider.overrideWith((_) => ethernetModel),
          wifiModelProvider.overrideWith((_) => wifiModel),
          hiddenWifiModelProvider.overrideWith((_) => hiddenWifiModel),
          timezoneModelProvider.overrideWith((_) => timezoneModel),
          identityModelProvider.overrideWith((_) => identityModel),
          ubuntuProModelProvider.overrideWith((_) => ubuntuProModel),
          telemetryModelProvider.overrideWith((_) => telemetryModel),
        ],
        child: tester.buildTestWizard(),
      ),
    );

    final windowClosed = YaruTestWindow.waitForClosed();

    await tester.pump(const Duration(seconds: 1));

    await tester.pumpAndSettle();
    final welcomePage = find.byType(WelcomePage);
    expect(welcomePage, findsOneWidget);
    final welcomeL10n = WelcomeLocalizations.of(tester.element(welcomePage));
    expect(
      find.text(welcomeL10n.welcomePageHeader(product.toString())),
      findsOneWidget,
    );
    expect(find.byType(BackWizardButton), findsNothing);

    await tester.tap(find.text(kWelcomeStart));
    await tester.pumpAndSettle();
    expect(find.byType(AppearancePage), findsOneWidget);
    verify(appearanceService.getAccent()).called(1);
    verify(appearanceService.getStyle()).called(1);

    final accent = find.byKey(const ValueKey('appearance-accent-blue'));
    await tester.ensureVisible(accent);
    await tester.pumpAndSettle();
    await tester.tap(accent);
    await tester.pumpAndSettle();
    verify(appearanceService.setAccent('blue')).called(1);

    final darkStyle = find.byKey(const ValueKey('appearance-style-dark'));
    await tester.ensureVisible(darkStyle);
    await tester.pumpAndSettle();
    await tester.tap(darkStyle);
    await tester.pumpAndSettle();
    verify(appearanceService.setStyle(AppearanceStyle.dark)).called(1);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(LocalePage), findsOneWidget);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(AccessibilityPage), findsOneWidget);
    verify(accessibilityModel.init()).called(1);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(KeyboardPage), findsOneWidget);
    verify(keyboardModel.init()).called(1);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(NetworkPage), findsOneWidget);
    verify(networkModel.init()).called(1);

    await tester.tapNext();
    await tester.pumpAndSettle();
    final eulaPage = find.byType(EulaPage);
    expect(eulaPage, findsOneWidget);
    final l10n = EulaLocalizations.of(tester.element(eulaPage));
    final checkbox = find.checkButton(l10n.eulaAcceptTerms);
    expect(checkbox, findsOneWidget);
    expect(checkbox, isNotChecked);
    await tester.tap(checkbox);
    await tester.pumpAndSettle();

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(IdentityPage), findsOneWidget);
    verify(identityModel.init()).called(1);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(UbuntuProOnboardingPage), findsOneWidget);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(UbuntuProPage), findsOneWidget);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(UbuntuProSuccessAttachPage), findsOneWidget);

    await tester.tapNext();
    await tester.pumpUntil(find.byType(TimezonePage));
    await tester.pumpAndSettle();
    expect(find.byType(TimezonePage), findsOneWidget);
    verify(timezoneModel.init()).called(1);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(TelemetryPage), findsOneWidget);
    verify(telemetryModel.init()).called(1);

    await tester.tapDone();
    await tester.pumpAndSettle();

    await expectLater(windowClosed, completes);
  });

  testWidgets('welcome wizard', (tester) async {
    final welcomeModel = buildWelcomeModel();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [welcomeModel],
        child: tester.buildTestWizard(welcome: true),
      ),
    );

    final windowClosed = YaruTestWindow.waitForClosed();

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    final welcomePage = find.byType(WelcomePage);
    expect(welcomePage, findsOneWidget);
    expect(
      tester.widget<WelcomePage>(welcomePage).mode,
      WelcomeMode.existingUser,
    );

    expect(
      find.text(kWelcomeExistingUserSubtitlePlaceholder),
      findsOneWidget,
    );
    expect(find.text(kWelcomePartAccount), findsNothing);
    expect(find.text(kWelcomeStart), findsNothing);
    expect(find.doneLabel, findsOneWidget);

    await tester.tapDone();
    await tester.pumpAndSettle();

    await expectLater(windowClosed, completes);
  });

  testWidgets('back from appearance', (tester) async {
    final initModel = buildInitModel();
    final welcomeModel = buildWelcomeModel();
    final localeModel = buildLocaleModel();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          initModelProvider.overrideWith((_) => initModel),
          welcomeModel,
          localeModelProvider.overrideWith((_) => localeModel),
        ],
        child: tester.buildTestWizard(),
      ),
    );

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text(kWelcomeStart));
    await tester.pumpAndSettle();
    expect(find.byType(AppearancePage), findsOneWidget);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(LocalePage), findsOneWidget);

    await tester.tapBack();
    await tester.pumpAndSettle();
    expect(find.byType(AppearancePage), findsOneWidget);

    await tester.tapBack();
    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);
  });

  testWidgets('pages', (tester) async {
    final initModel = buildInitModel(
      pages: [
        InitStep.welcome.route,
        InitStep.keyboard.route,
        InitStep.identity.route,
        InitStep.telemetry.route,
      ],
    );
    final welcomeModel = buildWelcomeModel();
    final keyboardModel = buildKeyboardModel();
    final identityModel = buildIdentityModel(isValid: true);
    final telemetryModel = buildTelemetryModel();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          initModelProvider.overrideWith((_) => initModel),
          welcomeModel,
          keyboardModelProvider.overrideWith((_) => keyboardModel),
          identityModelProvider.overrideWith((_) => identityModel),
          telemetryModelProvider.overrideWith((_) => telemetryModel),
        ],
        child: tester.buildTestWizard(),
      ),
    );

    await tester.pump(const Duration(seconds: 1));

    await tester.pumpAndSettle();
    expect(find.byType(WelcomePage), findsOneWidget);

    await tester.tap(find.text(kWelcomeStart));
    await tester.pumpAndSettle();
    expect(find.byType(KeyboardPage), findsOneWidget);
    verify(keyboardModel.init()).called(1);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(IdentityPage), findsOneWidget);
    verify(identityModel.init()).called(1);

    await tester.tapNext();
    await tester.pumpAndSettle();
    expect(find.byType(TelemetryPage), findsOneWidget);
    verify(telemetryModel.init()).called(1);

    final windowClosed = YaruTestWindow.waitForClosed();

    await tester.tapDone();
    await tester.pumpAndSettle();

    await expectLater(windowClosed, completes);
  });

  group('error page', () {
    testWidgets('init wizard', (tester) async {
      final initModel = buildInitModel(pages: [InitStep.locale.route]);
      final localeModel = buildLocaleModel(error: Exception());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            initModelProvider.overrideWith((_) => initModel),
            localeModelProvider.overrideWith((_) => localeModel),
          ],
          child: tester.buildTestWizard(),
        ),
      );
      await tester.pump(const Duration(seconds: 1));

      await tester.pumpAndSettle();
      expect(find.byType(LocalePage), findsNothing);
      expect(find.byType(ErrorPage), findsOneWidget);
    });

    testWidgets('welcome wizard', (tester) async {
      final welcomeModel = buildWelcomeModel(error: Exception());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [welcomeModel],
          child: tester.buildTestWizard(welcome: true),
        ),
      );
      await tester.pump(const Duration(seconds: 1));

      await tester.pumpAndSettle();
      expect(find.byType(WelcomePage), findsNothing);
      expect(find.byType(ErrorPage), findsOneWidget);
    });
  });
}

extension on WidgetTester {
  Widget buildTestWizard({bool welcome = false}) {
    return WizardApp(
      localizationsDelegates: GlobalUbuntuInitLocalizations.delegates,
      supportedLocales: supportedLocales,
      home: DefaultAssetBundle(
        bundle: ProxyAssetBundle(rootBundle, package: 'ubuntu_init'),
        child: welcome ? const WelcomeWizard() : const InitWizard(),
      ),
    );
  }
}
