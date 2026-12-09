import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_constants.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_link.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_placeholders.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_title.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
import 'package:yaru/yaru.dart';

const _welcomeLeadMaxWidth = 640.0;
const _welcomePlanConnectorWidth = 28.0;
const _welcomePlanMaxWidth = 860.0;

/// The main welcome message and the parts that setup will cover.
class WelcomeHome extends StatelessWidget {
  const WelcomeHome({
    required this.product,
    required this.onSeeWhatsNew,
    required this.titleFocusNode,
    required this.seeWhatsNewFocusNode,
    super.key,
  });

  final String product;
  final VoidCallback onSeeWhatsNew;
  final FocusNode titleFocusNode;
  final FocusNode seeWhatsNewFocusNode;

  @override
  Widget build(BuildContext context) {
    final l10n = WelcomeLocalizations.of(context);
    final theme = Theme.of(context);
    final leadStyle = theme.textTheme.bodyLarge!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: kWelcomeContentMaxWidth,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              WelcomeTitle(
                text: l10n.welcomePageHeader(product),
                focusNode: titleFocusNode,
              ),
              const SizedBox(height: kWizardSpacing / 2),
              ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: _welcomeLeadMaxWidth,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      kWelcomeLeadIntro,
                      textAlign: TextAlign.center,
                      style: leadStyle,
                    ),
                    Text(
                      kWelcomeLeadPromise,
                      textAlign: TextAlign.center,
                      style: leadStyle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: kWizardSpacing * 2),
        const WelcomePlan(),
        const SizedBox(height: kWizardSpacing * 2),
        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: kWelcomeContentMaxWidth,
          ),
          child: WelcomeLink(
            label: kWelcomeSeeWhatsNew,
            onPressed: onSeeWhatsNew,
            focusNode: seeWhatsNewFocusNode,
          ),
        ),
      ],
    );
  }
}

/// The parts of setup, shown as an icon-and-title row.
class WelcomePlan extends StatelessWidget {
  const WelcomePlan({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: kWelcomePlanSemanticLabel,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _welcomePlanMaxWidth),
        child: Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const _PlanEntry(
              icon: YaruIcons.log_in,
              label: kWelcomePartAccount,
            ),
            const _PlanConnector(),
            const _PlanEntry(
              icon: YaruIcons.colors,
              label: kWelcomePartPreferences,
            ),
            const _PlanConnector(),
            const _PlanEntry(
              icon: YaruIcons.application_bag,
              label: kWelcomePartSoftware,
            ),
            const _PlanConnector(),
            const _PlanEntry(
              icon: YaruIcons.folder,
              label: kWelcomePartFiles,
            ),
            const _PlanConnector(),
            const _PlanEntry(
              icon: YaruIcons.ok,
              label: kWelcomePartReady,
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanEntry extends StatelessWidget {
  const _PlanEntry({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: kYaruIconSize,
          color: theme.colorScheme.onSurface,
        ),
        const SizedBox(width: kWizardSpacing / 2),
        Text(
          label,
          style: theme.textTheme.titleSmall,
        ),
      ],
    );
  }
}

class _PlanConnector extends StatelessWidget {
  const _PlanConnector();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _welcomePlanConnectorWidth,
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: kWizardSpacing / 2),
      color: Theme.of(context).colorScheme.outlineVariant.withAlpha(70),
    );
  }
}
