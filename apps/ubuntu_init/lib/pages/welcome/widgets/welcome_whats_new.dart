import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_link.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
import 'package:yaru/yaru.dart';

const _welcomeWhatsNewContentWidth = 800.0;
const _welcomeStatCardOpacity = 0.08;

/// The optional What's new view shown in place of the welcome message.
class WelcomeWhatsNew extends StatelessWidget {
  const WelcomeWhatsNew({
    required this.product,
    required this.onBack,
    required this.titleFocusNode,
    super.key,
  });

  final String product;
  final VoidCallback onBack;
  final FocusNode titleFocusNode;

  @override
  Widget build(BuildContext context) {
    final l10n = WelcomeLocalizations.of(context);
    final theme = Theme.of(context);
    final stats = <({String value, String description})>[
      (
        value: l10n.welcomeWhatsNewBootTime,
        description: l10n.welcomeWhatsNewBootTimeDescription,
      ),
      (
        value: l10n.welcomeWhatsNewMemory,
        description: l10n.welcomeWhatsNewMemoryDescription,
      ),
      (
        value: l10n.welcomeWhatsNewSecurity,
        description: l10n.welcomeWhatsNewSecurityDescription,
      ),
      (
        value: l10n.welcomeWhatsNewApps,
        description: l10n.welcomeWhatsNewAppsDescription,
      ),
    ];
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: _welcomeWhatsNewContentWidth,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Focus(
            focusNode: titleFocusNode,
            skipTraversal: true,
            child: Semantics(
              header: true,
              child: Text(
                l10n.welcomeWhatsNewTitle(product),
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium,
              ),
            ),
          ),
          const SizedBox(height: kWizardBarSpacing),
          Text(
            l10n.welcomeWhatsNewSubtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: kWizardSpacing),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, stat) in stats.indexed) ...[
                  if (index > 0) const SizedBox(width: kWizardBarSpacing),
                  Expanded(
                    child: _WhatsNewStat(
                      value: stat.value,
                      description: stat.description,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: kWizardBarSpacing * 2),
          WelcomeLink(
            label: l10n.welcomeBackToWelcome,
            onPressed: onBack,
          ),
        ],
      ),
    );
  }
}

class _WhatsNewStat extends StatelessWidget {
  const _WhatsNewStat({required this.value, required this.description});

  final String value;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(kWizardSpacing / 2),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withValues(
          alpha: _welcomeStatCardOpacity,
        ),
        borderRadius: BorderRadius.circular(kYaruContainerRadius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: kWizardBarSpacing / 2),
          Text(
            description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall!.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
