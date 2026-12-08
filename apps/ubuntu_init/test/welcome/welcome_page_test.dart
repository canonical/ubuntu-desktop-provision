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
    expect(find.text(kWelcomeLeadIntro), findsOneWidget);
    expect(find.text(kWelcomeLeadPromise), findsOneWidget);
    expect(find.text(kWelcomePartAccount), findsOneWidget);
    expect(find.text(kWelcomePartPreferences), findsOneWidget);
    expect(find.text(kWelcomePartSoftware), findsOneWidget);
    expect(find.text(kWelcomePartFiles), findsOneWidget);
    expect(find.text(kWelcomePartReady), findsOneWidget);
    expect(find.text(kWelcomeSeeWhatsNew), findsOneWidget);
    expect(find.text(kWelcomeStart), findsOneWidget);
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
    expect(find.text(kWelcomeStart), findsNothing);
    expect(find.text(kWelcomePartAccount), findsNothing);
    expect(find.text(kWelcomeSeeWhatsNew), findsNothing);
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

    await tester.ensureVisible(find.text(kWelcomeSeeWhatsNew));
    await tester.pumpAndSettle();
    await tester.tap(find.text(kWelcomeSeeWhatsNew));
    await tester.pump();

    expect(_opacityOf(tester, WelcomeWhatsNew), 1);
  });

  testWidgets('shows what is new', (tester) async {
    final model = buildWelcomeModel(productInfo: product);

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text(kWelcomeSeeWhatsNew));
    await tester.pumpAndSettle();
    await tester.tap(find.text(kWelcomeSeeWhatsNew));
    await tester.pumpAndSettle();

    expect(
      find.text(welcomeWhatsNewTitle(product.toString())),
      findsOneWidget,
    );
    expect(find.text(kWelcomeWhatsNewSubtitlePlaceholder), findsOneWidget);
    expect(find.text(kWelcomeBootTimePlaceholder), findsOneWidget);
    expect(find.text(kWelcomeMemoryPlaceholder), findsOneWidget);
    expect(find.text(kWelcomeSecuritySupportPlaceholder), findsOneWidget);
    expect(find.text(kWelcomeWhatsNewApps), findsOneWidget);
    expect(find.text(kWelcomeBackToWelcome), findsOneWidget);
    expect(_opacityOf(tester, WelcomeHome), 0);
    expect(_opacityOf(tester, WelcomeWhatsNew), 1);
    expect(
      _hasFocus(
        tester,
        welcomeWhatsNewTitle(product.toString()),
      ),
      isTrue,
    );

    await tester.tap(find.text(kWelcomeBackToWelcome));
    await tester.pumpAndSettle();

    expect(find.text(kWelcomeSeeWhatsNew), findsOneWidget);
    expect(_opacityOf(tester, WelcomeHome), 1);
    expect(_opacityOf(tester, WelcomeWhatsNew), 0);
    expect(
      tester
          .widget<TextButton>(
            find.widgetWithText(TextButton, kWelcomeSeeWhatsNew),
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
