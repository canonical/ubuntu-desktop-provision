import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_placeholders.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
import 'package:yaru/yaru.dart';

const _welcomeStatCardOpacity = 0.08;

class WelcomeReleaseHighlights extends StatelessWidget {
  const WelcomeReleaseHighlights({
    required this.subtitle,
    super.key,
  });

  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final l10n = WelcomeLocalizations.of(context);
    final theme = Theme.of(context);
    final stats = <({String value, String description})>[
      (
        value: kWelcomeBootTimePlaceholder,
        description: l10n.welcomeWhatsNewBootTimeDescription,
      ),
      (
        value: kWelcomeMemoryPlaceholder,
        description: l10n.welcomeWhatsNewMemoryDescription,
      ),
      (
        value: kWelcomeSecuritySupportPlaceholder,
        description: l10n.welcomeWhatsNewSecurityDescription,
      ),
      (
        value: l10n.welcomeWhatsNewApps,
        description: l10n.welcomeWhatsNewAppsDescription,
      ),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          subtitle,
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
      ],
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
