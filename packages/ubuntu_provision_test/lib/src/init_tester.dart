import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_placeholders.dart';
import 'package:ubuntu_init/ubuntu_init.dart';
import 'package:ubuntu_provision_test/src/wizard_tester.dart';
import 'package:ubuntu_test/ubuntu_test.dart';
import 'package:yaru_test/yaru_test.dart';

extension UbuntuInitPageTester on WidgetTester {
  Future<void> testWelcomePage({
    String? screenshot,
    bool shouldNavigate = true,
  }) async {
    await pumpUntilPage(WelcomePage);

    expect(find.text(kWelcomeStart), findsOneWidget);

    if (screenshot != null) {
      await takeScreenshot(screenshot);
    }

    if (shouldNavigate) {
      await tap(find.text(kWelcomeStart));
      await pumpAndSettle();
    }
  }

  Future<void> testWelcomeExistingUserPage({
    String? screenshot,
    bool shouldNavigate = true,
  }) async {
    await pumpUntilPage(WelcomePage);

    expect(
      find.text(kWelcomeExistingUserSubtitlePlaceholder),
      findsOneWidget,
    );
    expect(find.text(kWelcomePartAccount), findsNothing);
    expect(find.text(kWelcomeStart), findsNothing);
    expect(find.doneLabel, findsOneWidget);

    if (screenshot != null) {
      await takeScreenshot(screenshot);
    }

    if (shouldNavigate) {
      await tapDone();
      await pumpAndSettle();
    }
  }

  Future<void> testAppearancePage({
    String? accent,
    AppearanceStyle? style,
    String? screenshot,
    bool shouldNavigate = true,
  }) async {
    await pumpUntilPage(AppearancePage);

    final context = element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);

    expect(find.titleBar(l10n.appearancePageTitle), findsOneWidget);
    expect(find.text(l10n.appearanceHeader), findsOneWidget);
    expect(find.text(l10n.appearanceDescription), findsOneWidget);
    expect(find.text(l10n.appearanceStyleDefault), findsOneWidget);
    expect(find.text(l10n.appearanceStyleDark), findsOneWidget);
    expect(find.text(kAppearanceDefaultNotePlaceholder), findsOneWidget);
    expect(find.text(l10n.appearanceAccentColor), findsOneWidget);

    if (style != null) {
      final key = style == AppearanceStyle.dark
          ? const ValueKey('appearance-style-dark')
          : const ValueKey('appearance-style-default');
      final finder = find.byKey(key);
      await ensureVisible(finder);
      await pumpAndSettle();
      await tap(finder);
      await pumpAndSettle();
    }

    if (accent != null) {
      final finder = find.byKey(ValueKey('appearance-accent-$accent'));
      await ensureVisible(finder);
      await pumpAndSettle();
      await tap(finder);
      await pumpAndSettle();

      final appearanceAccent = AppearanceAccent.values.firstWhere(
        (value) => value.name == accent,
      );
      expect(
        find.text(appearanceAccentName(l10n, appearanceAccent)),
        findsOneWidget,
      );
    }

    if (screenshot != null) {
      await takeScreenshot(screenshot);
    }

    if (shouldNavigate) {
      await tapNext();
      await pumpAndSettle();
    }
  }

  Future<void> testTelemetryPage({
    bool? enabled,
    String? screenshot,
    bool shouldNavigate = true,
  }) async {
    await pumpUntilPage(TelemetryPage);

    final context = element(find.byType(TelemetryPage));
    final l10n = TelemetryLocalizations.of(context);

    expect(find.titleBar(l10n.telemetryPageTitle), findsOneWidget);

    if (enabled != null) {
      await tapRadio(enabled);
    }
    await pumpAndSettle();

    if (screenshot != null) {
      await takeScreenshot(screenshot);
    }

    if (shouldNavigate) {
      await tapDone();
      await pumpAndSettle();
    }
  }

  Future<void> testUbuntuProPage({
    String? screenshot,
  }) async {
    await pumpUntilPage(UbuntuProPage);

    final context = element(find.byType(UbuntuProPage));
    final l10n = UbuntuProLocalizations.of(context);

    expect(find.titleBar(l10n.ubuntuProPageTitle), findsOneWidget);

    if (screenshot != null) {
      await takeScreenshot(screenshot);
    }
  }

  Future<void> testUbunutuProOnboardingPage({
    String? screenshot,
    bool shouldNavigate = true,
  }) async {
    await pumpUntilPage(UbuntuProOnboardingPage);

    final context = element(find.byType(UbuntuProOnboardingPage));
    final l10n = UbuntuProLocalizations.of(context);

    expect(find.titleBar(l10n.ubuntuProPageTitle), findsOneWidget);

    final tileFinder = find.byType(ProOnboardingSelectionTile);
    expect(tileFinder, findsExactly(2));

    await tap(tileFinder.first);

    await pumpAndSettle();

    if (screenshot != null) {
      await takeScreenshot(screenshot);
    }

    if (shouldNavigate) {
      await tapNext();
      await pumpAndSettle();
    }
  }

  Future<void> testUbuntuProSuccessAttachProPage({
    String? screenshot,
  }) async {
    await pumpUntilPage(UbuntuProSuccessAttachPage);

    final context = element(find.byType(UbuntuProSuccessAttachPage));
    final l10n = UbuntuProLocalizations.of(context);

    expect(find.titleBar(l10n.ubuntuProPageTitle), findsOneWidget);

    if (screenshot != null) {
      await takeScreenshot(screenshot);
    }
  }
}
