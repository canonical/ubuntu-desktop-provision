import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_init/pages/appearance/appearance_l10n.dart';
import 'package:ubuntu_init/pages/appearance/appearance_model.dart';
import 'package:ubuntu_init/pages/appearance/appearance_widgets.dart';
import 'package:ubuntu_init/services.dart';
import 'package:ubuntu_provision/interfaces.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
import 'package:yaru/yaru.dart';

class AppearancePage extends ConsumerStatefulWidget with ProvisioningPage {
  const AppearancePage({super.key});

  @override
  Future<bool> load(BuildContext context, WidgetRef ref) {
    return ref.read(appearanceModelProvider.notifier).init();
  }

  @override
  ConsumerState<AppearancePage> createState() => _AppearancePageState();
}

class _AppearancePageState extends ConsumerState<AppearancePage> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppearanceLocalizations.of(context);
    final model = ref.watch(appearanceModelProvider);
    final notifier = ref.read(appearanceModelProvider.notifier);
    final theme = Theme.of(context);
    final secondaryTextColor =
        !theme.colorScheme.isHighContrast && theme.brightness == Brightness.dark
            ? kAppearanceDescriptionDark
            : theme.colorScheme.onSurfaceVariant;

    return WizardPage(
      title: YaruWindowTitleBar(
        title: Text(l10n.appearancePageTitle),
      ),
      bottomBar: WizardBar(
        leading: const BackWizardButton(),
        trailing: const [
          NextWizardButton(),
        ],
      ),
      content: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: kAppearancePreviewMaxWidth,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: kWizardSpacing),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FocusBorderFocus(
                  autofocus: true,
                  child: Semantics(
                    // TODO: Re-enable `header: true` once upstream Flutter Linux AT-SPI bug is fixed. https://github.com/flutter/flutter/issues/184568
                    child: Text(
                      l10n.appearanceHeader,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                ),
                const SizedBox(height: kAppearanceTitleDescriptionSpacing),
                Text(
                  l10n.appearanceDescription,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: secondaryTextColor,
                  ),
                ),
                const SizedBox(height: kAppearanceSectionSpacing),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final availableWidth = math.min(
                      constraints.maxWidth,
                      kAppearancePreviewMaxWidth,
                    );
                    final width = math.max(
                      0.0,
                      (availableWidth - kAppearancePreviewGap) / 2,
                    );
                    return Semantics(
                      container: true,
                      label: l10n.appearanceStyleLabel,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppearanceOption(
                            width: width,
                            key: const ValueKey('appearance-style-default'),
                            label: l10n.appearanceStyleDefault,
                            selected:
                                model.style == AppearanceStyle.defaultStyle,
                            accentColor: model.accent.color,
                            onPressed: () => unawaited(
                              notifier.setStyle(AppearanceStyle.defaultStyle),
                            ),
                            preview: AppearancePreview(
                              accent: model.accent,
                              brightness: Brightness.light,
                            ),
                          ),
                          const SizedBox(width: kAppearancePreviewGap),
                          AppearanceOption(
                            width: width,
                            key: const ValueKey('appearance-style-dark'),
                            label: l10n.appearanceStyleDark,
                            selected: model.style == AppearanceStyle.dark,
                            accentColor: model.accent.color,
                            onPressed: () => unawaited(
                              notifier.setStyle(AppearanceStyle.dark),
                            ),
                            preview: AppearancePreview(
                              accent: model.accent,
                              brightness: Brightness.dark,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                if (model.hasOledDisplay) ...[
                  const SizedBox(height: kWizardSpacing / 2),
                  Text(
                    l10n.appearanceOledNote,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: secondaryTextColor,
                    ),
                  ),
                ],
                const SizedBox(height: kAppearanceSectionSpacing),
                Semantics(
                  container: true,
                  label: l10n.appearanceAccentColor,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ExcludeSemantics(
                        child: Text(
                          l10n.appearanceAccentColor,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      const SizedBox(height: kWizardSpacing / 2),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: kAppearanceAccentSwatchLayoutGap,
                        runSpacing: kAppearanceAccentSwatchLayoutGap,
                        children: [
                          for (final accent in AppearanceAccent.values)
                            AppearanceAccentSwatch(
                              key: ValueKey(
                                'appearance-accent-${accent.name}',
                              ),
                              accent: accent,
                              label: appearanceAccentName(l10n, accent),
                              selected: accent == model.accent,
                              onPressed: () =>
                                  unawaited(notifier.setAccent(accent)),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: kWizardSpacing),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
