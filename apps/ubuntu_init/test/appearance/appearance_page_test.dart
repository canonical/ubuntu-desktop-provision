import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

  test('preview colours match the prototype', () {
    expect(
      kAppearancePreviewWindowLight,
      const Color.fromARGB(255, 250, 250, 250),
    );
    expect(
      kAppearancePreviewWindowDark,
      const Color.fromARGB(255, 32, 32, 32),
    );
    expect(
      kAppearancePreviewTitleBarLight,
      const Color.fromARGB(255, 235, 235, 235),
    );
    expect(
      kAppearancePreviewTitleBarDark,
      const Color.fromARGB(255, 48, 48, 48),
    );
    expect(
      kAppearancePreviewBorderLight,
      const Color.fromARGB(255, 250, 250, 250),
    );
    expect(
      kAppearancePreviewBorderDark,
      const Color.fromARGB(255, 59, 59, 59),
    );
    expect(kAppearanceAccentSwatchLayoutGap, 4.0);
  });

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
    expect(find.text(l10n.appearanceOledNote), findsNothing);
    expect(find.text(l10n.appearanceAccentColor), findsOneWidget);
    expect(find.byType(AppearancePreview), findsNWidgets(2));
    expect(
      find.descendant(
        of: find.byType(AppearancePage),
        matching: find.byType(Image),
      ),
      findsNothing,
    );

    for (final accent in AppearanceAccent.values) {
      expect(
        find.byKey(ValueKey('appearance-accent-${accent.name}')),
        findsOneWidget,
      );
    }
  });

  testWidgets('hides the close button', (tester) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final titleBar = tester.widget<YaruWindowTitleBar>(
      find.byType(YaruWindowTitleBar),
    );
    expect(titleBar.isClosable, isFalse);
    expect(titleBar.heroTag, isNull);
  });

  testWidgets('shows the OLED note on OLED displays', (tester) async {
    final model = buildAppearanceModel(hasOledDisplay: true);

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);

    expect(find.text(l10n.appearanceOledNote), findsOneWidget);
  });

  testWidgets('exposes the OLED note to screen readers', (tester) async {
    final semantics = tester.ensureSemantics();
    final model = buildAppearanceModel(hasOledDisplay: true);

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);

    expect(
      find.bySemanticsLabel(RegExp(RegExp.escape(l10n.appearanceOledNote))),
      findsOneWidget,
    );

    semantics.dispose();
  });

  testWidgets('labels the appearance groups', (tester) async {
    final semantics = tester.ensureSemantics();

    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);

    expect(find.bySemanticsLabel(l10n.appearanceStyleLabel), findsOneWidget);
    expect(find.bySemanticsLabel(l10n.appearanceAccentColor), findsOneWidget);

    semantics.dispose();
  });

  testWidgets('exposes the title as a header', (tester) async {
    final semantics = tester.ensureSemantics();

    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);

    expect(
      tester.getSemantics(find.text(l10n.appearanceHeader)),
      isSemantics(label: l10n.appearanceHeader, isHeader: true),
    );

    semantics.dispose();
  });

  testWidgets('exposes focus state for style options and swatches', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();

    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);

    expect(
      tester.getSemantics(find.bySemanticsLabel(l10n.appearanceStyleDefault)),
      isSemantics(
        label: l10n.appearanceStyleDefault,
        isButton: true,
        hasCheckedState: true,
        isChecked: true,
        isInMutuallyExclusiveGroup: true,
        isFocusable: true,
        isFocused: false,
        hasTapAction: true,
        hasFocusAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel(l10n.appearanceAccentOrange)),
      isSemantics(
        label: l10n.appearanceAccentOrange,
        isButton: true,
        hasCheckedState: true,
        isChecked: true,
        isInMutuallyExclusiveGroup: true,
        isFocusable: true,
        isFocused: false,
        hasTapAction: true,
        hasFocusAction: true,
      ),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(find.bySemanticsLabel(l10n.appearanceStyleDefault)),
      isSemantics(isFocused: true),
    );

    semantics.dispose();
  });

  testWidgets('draws the style focus ring outside the selection ring', (
    tester,
  ) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final focusBorder = tester.widget<YaruFocusBorder>(
      find.descendant(
        of: find.byKey(const ValueKey('appearance-style-default')),
        matching: find.byType(YaruFocusBorder),
      ),
    );

    expect(
      focusBorder.borderRadius,
      BorderRadius.circular(kAppearancePreviewRadius),
    );
    expect(focusBorder.borderWidth, kAppearanceStyleFocusWidth);
    expect(focusBorder.borderStrokeAlign, kAppearanceStyleFocusStrokeAlign);
    expect(
      kAppearanceStyleFocusWidth * (focusBorder.borderStrokeAlign! - 1) / 2,
      kAppearanceStyleFocusOffset,
    );
    expect(
      kAppearanceStyleFocusOffset,
      greaterThan(
        kAppearanceStyleSelectionGap + kAppearanceStyleSelectionWidth,
      ),
    );
  });

  testWidgets('uses the standard focus color for accent swatches', (
    tester,
  ) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final focusBorder = tester.widget<YaruFocusBorder>(
      find.descendant(
        of: find.byKey(const ValueKey('appearance-accent-orange')),
        matching: find.byType(YaruFocusBorder),
      ),
    );

    expect(focusBorder.borderColor, isNull);
    expect(focusBorder.borderStrokeAlign, BorderSide.strokeAlignOutside);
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

    const orangeKey = ValueKey('appearance-accent-orange');
    const blueKey = ValueKey('appearance-accent-blue');

    expect(
      tester.widget<AppearanceAccentSwatch>(find.byKey(orangeKey)).selected,
      isTrue,
    );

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
    expect(
      tester
          .widget<AppearanceOption>(
            find.byKey(const ValueKey('appearance-style-default')),
          )
          .accentColor,
      AppearanceAccent.blue.color,
    );
  });

  testWidgets('previews use the selected accent', (tester) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final previews = tester
        .widgetList<AppearancePreview>(find.byType(AppearancePreview))
        .toList();
    expect(previews, hasLength(2));
    expect(previews[0].brightness, Brightness.light);
    expect(previews[1].brightness, Brightness.dark);
    expect(
      previews.every((preview) => preview.accent == AppearanceAccent.orange),
      isTrue,
    );

    final blue = find.byKey(const ValueKey('appearance-accent-blue'));
    await tester.ensureVisible(blue);
    await tester.pumpAndSettle();
    await tester.tap(blue);
    await tester.pumpAndSettle();

    final updatedPreviews = tester
        .widgetList<AppearancePreview>(find.byType(AppearancePreview))
        .toList();
    expect(
      updatedPreviews.every(
        (preview) => preview.accent == AppearanceAccent.blue,
      ),
      isTrue,
    );

    final lightPreview = find.byType(AppearancePreview).first;
    final lightPaint = find.descendant(
      of: lightPreview,
      matching: find.byKey(const ValueKey('appearance-preview-paint')),
    );
    final lightTheme = Theme.of(tester.element(lightPaint));
    expect(lightTheme.brightness, Brightness.light);
    expect(
      lightTheme.colorScheme.primary,
      AppearanceAccent.blue.variant.theme.colorScheme.primary,
    );

    final darkPreview = find.byType(AppearancePreview).last;
    final darkPaint = find.descendant(
      of: darkPreview,
      matching: find.byKey(const ValueKey('appearance-preview-paint')),
    );
    final darkTheme = Theme.of(tester.element(darkPaint));
    expect(darkTheme.brightness, Brightness.dark);
    expect(
      darkTheme.colorScheme.primary,
      AppearanceAccent.blue.variant.darkTheme.colorScheme.primary,
    );
  });

  for (final (accent, variant) in [
    (AppearanceAccent.teal, YaruVariant.prussianGreen),
    (AppearanceAccent.green, YaruVariant.olive),
    (AppearanceAccent.slate, YaruVariant.sage),
  ]) {
    testWidgets('previews use the ${variant.name} palette variant', (
      tester,
    ) async {
      final model = buildAppearanceModel(accent: accent);

      await tester.pumpApp((_) => buildPage(model));
      await tester.pumpAndSettle();

      final lightPaint = find.descendant(
        of: find.byType(AppearancePreview).first,
        matching: find.byKey(const ValueKey('appearance-preview-paint')),
      );
      final theme = Theme.of(tester.element(lightPaint));

      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.primary, variant.theme.colorScheme.primary);
    });
  }

  testWidgets('focuses the title', (tester) async {
    final model = buildAppearanceModel();

    await tester.pumpApp((_) => buildPage(model));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(AppearancePage));
    final l10n = AppearanceLocalizations.of(context);
    final title = find.text(l10n.appearanceHeader);

    expect(Focus.of(tester.element(title)).hasFocus, isTrue);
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
