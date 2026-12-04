import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/welcome_model.dart';
import 'package:ubuntu_init/pages/welcome/welcome_page.dart';
import 'package:ubuntu_init/pages/welcome/welcome_widgets.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';

import 'test_welcome.dart';

void main() {
  const product = ProductInfo(name: 'Ubuntu', version: '28.04');

  Widget buildPage(WelcomeModel model) {
    return ProviderScope(
      overrides: [
        welcomeModelProvider.overrideWith((_) => model),
      ],
      child: const WelcomePage(),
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
    expect(find.byType(WelcomeWhatsNew), findsNothing);
  });

  testWidgets('shows what is new', (tester) async {
    final model = buildWelcomeModel(productInfo: product);

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(WelcomePage));
    final l10n = WelcomeLocalizations.of(context);

    await tester.tap(find.text(l10n.welcomeSeeWhatsNew));
    await tester.pumpAndSettle();

    expect(
      find.text(l10n.welcomeWhatsNewTitle(product.toString())),
      findsOneWidget,
    );
    expect(find.text(l10n.welcomeWhatsNewSubtitle), findsOneWidget);
    expect(find.text(l10n.welcomeWhatsNewBootTime), findsOneWidget);
    expect(find.text(l10n.welcomeWhatsNewMemory), findsOneWidget);
    expect(find.text(l10n.welcomeWhatsNewSecurity), findsOneWidget);
    expect(find.text(l10n.welcomeWhatsNewApps), findsOneWidget);
    expect(find.text(l10n.welcomeBackToWelcome), findsOneWidget);
    expect(find.text(l10n.welcomeSeeWhatsNew), findsNothing);

    await tester.tap(find.text(l10n.welcomeBackToWelcome));
    await tester.pumpAndSettle();

    expect(find.text(l10n.welcomeSeeWhatsNew), findsOneWidget);
    expect(find.byType(WelcomeWhatsNew), findsNothing);
  });
}
