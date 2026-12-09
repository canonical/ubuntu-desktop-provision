import 'dart:async';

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
  final _titleFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _titleFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _titleFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppearanceLocalizations.of(context);
    final model = ref.watch(appearanceModelProvider);
    final notifier = ref.read(appearanceModelProvider.notifier);
    final theme = Theme.of(context);
    final accentName = appearanceAccentName(l10n, model.accent);
    final width = MediaQuery.sizeOf(context).width / 3;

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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: kWizardSpacing),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Focus(
                focusNode: _titleFocusNode,
                skipTraversal: true,
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.appearanceHeader,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ),
              const SizedBox(height: kWizardSpacing / 2),
              Text(
                l10n.appearanceDescription,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: kAppearanceSectionSpacing),
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppearanceOption(
                    width: width,
                    key: const ValueKey('appearance-style-default'),
                    label: l10n.appearanceStyleDefault,
                    selected: model.style == AppearanceStyle.defaultStyle,
                    accentColor: model.accent.color,
                    onPressed: () => unawaited(
                      notifier.setStyle(AppearanceStyle.defaultStyle),
                    ),
                    preview: const AppearancePreviewPlaceholder(
                      brightness: Brightness.light,
                    ),
                  ),
                  SizedBox(width: width / 20),
                  AppearanceOption(
                    width: width,
                    key: const ValueKey('appearance-style-dark'),
                    label: l10n.appearanceStyleDark,
                    selected: model.style == AppearanceStyle.dark,
                    accentColor: model.accent.color,
                    onPressed: () => unawaited(
                      notifier.setStyle(AppearanceStyle.dark),
                    ),
                    preview: const AppearancePreviewPlaceholder(
                      brightness: Brightness.dark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: kWizardSpacing / 2),
              Text(
                l10n.appearanceDefaultNote,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: kAppearanceSectionSpacing),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.appearanceAccentColor,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(width: kWizardSpacing / 2),
                  Text(
                    accentName,
                    style: theme.textTheme.titleSmall,
                  ),
                ],
              ),
              const SizedBox(height: kWizardSpacing / 2),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: kAppearanceAccentSwatchGap,
                runSpacing: kAppearanceAccentSwatchGap,
                children: [
                  for (final variant in kAppearanceAccents)
                    AppearanceAccentSwatch(
                      key: ValueKey('appearance-accent-${variant.name}'),
                      variant: variant,
                      label: appearanceAccentName(l10n, variant),
                      selected: variant == model.accent,
                      onPressed: () => unawaited(notifier.setAccent(variant)),
                    ),
                ],
              ),
              const SizedBox(height: kWizardSpacing),
            ],
          ),
        ),
      ),
    );
  }
}
