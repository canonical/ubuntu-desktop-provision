import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_constants.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_placeholders.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_release_highlights.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_title.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';

class WelcomeExistingUser extends StatelessWidget {
  const WelcomeExistingUser({
    required this.product,
    required this.titleFocusNode,
    super.key,
  });

  final String product;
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
            text: l10n.welcomePageHeader(product),
            focusNode: titleFocusNode,
          ),
          const SizedBox(height: kWizardBarSpacing),
          const WelcomeReleaseHighlights(
            subtitle: kWelcomeExistingUserSubtitlePlaceholder,
          ),
        ],
      ),
    );
  }
}
