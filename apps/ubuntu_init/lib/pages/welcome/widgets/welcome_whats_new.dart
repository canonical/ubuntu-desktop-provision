import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_constants.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_link.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_placeholders.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_release_highlights.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_title.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';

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
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: kWelcomeContentMaxWidth,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          WelcomeTitle(
            text: l10n.welcomeWhatsNewTitle(product),
            focusNode: titleFocusNode,
          ),
          const SizedBox(height: kWizardBarSpacing),
          const WelcomeReleaseHighlights(
            subtitle: kWelcomeWhatsNewSubtitlePlaceholder,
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
