import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lottie/lottie.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/welcome_page.dart';
import 'package:ubuntu_init/pages/welcome/welcome_widgets.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';
import 'package:ubuntu_test/ubuntu_test.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';

import 'test_welcome.dart';

void main() {
  const product = ProductInfo(name: 'Ubuntu', version: '28.04');

  Widget buildPage(
    Override welcomeModel, {
    bool disableAnimations = false,
    WelcomeMode mode = WelcomeMode.firstBoot,
  }) {
    return ProviderScope(
      overrides: [
        welcomeModel,
      ],
      child: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            disableAnimations: disableAnimations,
          ),
          child: WelcomePage(mode: mode),
        ),
      ),
    );
  }

  testWidgets('shows welcome content', (tester) async {
    final model = buildWelcomeModel(productInfo: product);

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(WelcomePage));
    final l10n = WelcomeLocalizations.of(context);

    expect(
      find.text(l10n.welcomePageHeader(product.toString())),
      findsOneWidget,
    );
    expect(find.text(l10n.welcomeLeadIntro), findsOneWidget);
    expect(find.text(l10n.welcomeLeadPromise), findsOneWidget);
    expect(find.text(l10n.welcomePartAccount), findsOneWidget);
    expect(find.text(l10n.welcomePartPreferences), findsOneWidget);
    expect(find.text(l10n.welcomePartSoftware), findsOneWidget);
    expect(find.text(l10n.welcomePartFiles), findsOneWidget);
    expect(find.text(l10n.welcomePartReady), findsOneWidget);
    expect(find.text(l10n.welcomeSeeWhatsNew), findsOneWidget);
    expect(find.text(l10n.welcomeStart), findsOneWidget);
    expect(_opacityOf(tester, WelcomeHome), 1);
    expect(_opacityOf(tester, WelcomeWhatsNew), 0);
    expect(
      _hasFocus(
        tester,
        l10n.welcomePageHeader(product.toString()),
      ),
      isTrue,
    );
  });

  testWidgets('shows existing user welcome', (tester) async {
    final model = buildWelcomeModel(productInfo: product);

    await tester.pumpApp(
      (_) => buildPage(model, mode: WelcomeMode.existingUser),
      routeData: const WizardRouteData(
        hasPrevious: false,
        hasNext: false,
      ),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(WelcomePage));
    final l10n = WelcomeLocalizations.of(context);

    expect(find.byType(WelcomeExistingUser), findsOneWidget);
    expect(find.doneLabel, findsOneWidget);
    expect(find.text(l10n.welcomeStart), findsNothing);
    expect(find.text(l10n.welcomePartAccount), findsNothing);
    expect(find.text(l10n.welcomeSeeWhatsNew), findsNothing);
    expect(
      find.text(kWelcomeExistingUserSubtitlePlaceholder),
      findsOneWidget,
    );
    expect(
      find.text(kWelcomeWhatsNewSubtitlePlaceholder),
      findsNothing,
    );
    expect(find.text(kWelcomeBootTimePlaceholder), findsOneWidget);
    expect(
      _hasFocus(
        tester,
        l10n.welcomePageHeader(product.toString()),
      ),
      isTrue,
    );
  });

  testWidgets('reveals content after 200ms', (tester) async {
    final model = buildWelcomeModel(productInfo: product);

    await tester.pumpApp((_) => buildPage(model));
    await tester.pump();

    expect(_contentOpacity(tester), lessThan(0.01));

    await tester.pump(const Duration(milliseconds: 200));
    expect(_contentOpacity(tester), lessThan(0.01));

    await tester.pump(const Duration(milliseconds: 500));
    expect(_contentOpacity(tester), 1);
  });

  testWidgets('respects reduced motion', (tester) async {
    final model = buildWelcomeModel(productInfo: product);

    await tester.pumpApp(
      (_) => buildPage(model, disableAnimations: true),
    );
    await tester.pumpAndSettle();

    final lottie = tester.widget<LottieBuilder>(find.byType(LottieBuilder));
    final controller = lottie.controller! as AnimationController;
    expect(controller.isAnimating, isFalse);
    expect(controller.value, 1);
    expect(
      find.ancestor(
        of: find.byType(WelcomeHome),
        matching: find.byType(Opacity),
      ),
      findsNothing,
    );

    final context = tester.element(find.byType(WelcomePage));
    final l10n = WelcomeLocalizations.of(context);

    await tester.ensureVisible(find.text(l10n.welcomeSeeWhatsNew));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.welcomeSeeWhatsNew));
    await tester.pump();

    expect(_opacityOf(tester, WelcomeWhatsNew), 1);
  });

  testWidgets('shows what is new', (tester) async {
    final model = buildWelcomeModel(productInfo: product);

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(WelcomePage));
    final l10n = WelcomeLocalizations.of(context);

    await tester.ensureVisible(find.text(l10n.welcomeSeeWhatsNew));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.welcomeSeeWhatsNew));
    await tester.pumpAndSettle();

    expect(
      find.text(l10n.welcomeWhatsNewTitle(product.toString())),
      findsOneWidget,
    );
    expect(find.text(kWelcomeWhatsNewSubtitlePlaceholder), findsOneWidget);
    expect(find.text(kWelcomeBootTimePlaceholder), findsOneWidget);
    expect(find.text(kWelcomeMemoryPlaceholder), findsOneWidget);
    expect(find.text(kWelcomeSecuritySupportPlaceholder), findsOneWidget);
    expect(find.text(l10n.welcomeWhatsNewApps), findsOneWidget);
    expect(find.text(l10n.welcomeBackToWelcome), findsOneWidget);
    expect(_opacityOf(tester, WelcomeHome), 0);
    expect(_opacityOf(tester, WelcomeWhatsNew), 1);
    expect(
      _hasFocus(
        tester,
        l10n.welcomeWhatsNewTitle(product.toString()),
      ),
      isTrue,
    );

    await tester.tap(find.text(l10n.welcomeBackToWelcome));
    await tester.pumpAndSettle();

    expect(find.text(l10n.welcomeSeeWhatsNew), findsOneWidget);
    expect(_opacityOf(tester, WelcomeHome), 1);
    expect(_opacityOf(tester, WelcomeWhatsNew), 0);
    expect(
      tester
          .widget<TextButton>(
            find.widgetWithText(TextButton, l10n.welcomeSeeWhatsNew),
          )
          .focusNode
          ?.hasFocus,
      isTrue,
    );
  });
}

bool _hasFocus(WidgetTester tester, String text) {
  final focus = tester.widget<Focus>(
    find
        .ancestor(
          of: find.text(text),
          matching: find.byType(Focus),
        )
        .first,
  );
  return focus.focusNode?.hasFocus ?? false;
}

double _contentOpacity(WidgetTester tester) {
  return tester
      .widget<Opacity>(
        find
            .ancestor(
              of: find.byType(WelcomeHome),
              matching: find.byType(Opacity),
            )
            .first,
      )
      .opacity;
}

double _opacityOf(WidgetTester tester, Type type) {
  return tester
      .widget<AnimatedOpacity>(
        find
            .ancestor(
              of: find.byType(type),
              matching: find.byType(AnimatedOpacity),
            )
            .first,
      )
      .opacity;
}
