import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ubuntu_init/pages/appearance/appearance_l10n.dart';
import 'package:ubuntu_init/pages/appearance/appearance_page.dart';
import 'package:ubuntu_init/pages/appearance/appearance_widgets.dart';
import 'package:yaru/yaru.dart';

import 'test_appearance.dart';

void main() {
  Widget buildPage(Override model) {
    return ProviderScope(
      overrides: [model],
      child: const AppearancePage(),
    );
  }

  testWidgets('shows appearance content', (tester) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);

    expect(find.text(l10n.appearanceHeader), findsOneWidget);
    expect(find.text(l10n.appearanceDescription), findsOneWidget);
    expect(find.text(l10n.appearanceStyleDefault), findsOneWidget);
    expect(find.text(l10n.appearanceStyleDark), findsOneWidget);
    expect(find.text(l10n.appearanceDefaultNote), findsOneWidget);
    expect(find.text(l10n.appearanceAccentColor), findsOneWidget);
    expect(find.text(l10n.appearanceAccentOrange), findsOneWidget);
    expect(find.byType(AppearancePreviewPlaceholder), findsNWidgets(2));
    expect(
      find.descendant(
        of: find.byType(AppearancePage),
        matching: find.byType(Image),
      ),
      findsNothing,
    );

    for (final variant in kAppearanceAccents) {
      expect(
        find.byKey(ValueKey('appearance-accent-${variant.name}')),
        findsOneWidget,
      );
    }
  });

  testWidgets('selects style', (tester) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    const defaultKey = ValueKey('appearance-style-default');
    const darkKey = ValueKey('appearance-style-dark');

    expect(
      tester.widget<AppearanceOption>(find.byKey(defaultKey)).selected,
      isTrue,
    );
    expect(
      tester.widget<AppearanceOption>(find.byKey(darkKey)).selected,
      isFalse,
    );

    final dark = find.byKey(darkKey);
    await tester.ensureVisible(dark);
    await tester.pumpAndSettle();
    await tester.tap(dark);
    await tester.pumpAndSettle();

    expect(
      tester.widget<AppearanceOption>(find.byKey(defaultKey)).selected,
      isFalse,
    );
    expect(
      tester.widget<AppearanceOption>(find.byKey(darkKey)).selected,
      isTrue,
    );

    final defaultOption = find.byKey(defaultKey);
    await tester.ensureVisible(defaultOption);
    await tester.pumpAndSettle();
    await tester.tap(defaultOption);
    await tester.pumpAndSettle();

    expect(
      tester.widget<AppearanceOption>(find.byKey(defaultKey)).selected,
      isTrue,
    );
    expect(
      tester.widget<AppearanceOption>(find.byKey(darkKey)).selected,
      isFalse,
    );
  });

  testWidgets('selects accent', (tester) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);
    const orangeKey = ValueKey('appearance-accent-orange');
    const blueKey = ValueKey('appearance-accent-blue');

    expect(
      tester.widget<AppearanceAccentSwatch>(find.byKey(orangeKey)).selected,
      isTrue,
    );
    expect(find.text(l10n.appearanceAccentOrange), findsOneWidget);

    final blue = find.byKey(blueKey);
    await tester.ensureVisible(blue);
    await tester.pumpAndSettle();
    await tester.tap(blue);
    await tester.pumpAndSettle();

    expect(
      tester.widget<AppearanceAccentSwatch>(find.byKey(orangeKey)).selected,
      isFalse,
    );
    expect(
      tester.widget<AppearanceAccentSwatch>(find.byKey(blueKey)).selected,
      isTrue,
    );
    expect(find.text(l10n.appearanceAccentBlue), findsOneWidget);
    expect(
      tester
          .widget<AppearanceOption>(
            find.byKey(const ValueKey('appearance-style-default')),
          )
          .accentColor,
      YaruVariant.blue.color,
    );
  });

  testWidgets('focuses the title', (tester) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);
    final focus = tester.widget<Focus>(
      find
          .ancestor(
            of: find.text(l10n.appearanceHeader),
            matching: find.byType(Focus),
          )
          .first,
    );

    expect(focus.focusNode?.hasFocus, isTrue);
  });

  testWidgets('fits narrow windows', (tester) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    tester.view.physicalSize = const Size(420, 680);
    addTearDown(tester.view.reset);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(AppearancePage), findsOneWidget);
  });
}
