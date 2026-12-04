import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/welcome_model.dart';
import 'package:ubuntu_init/pages/welcome/welcome_widgets.dart';
import 'package:ubuntu_provision/interfaces.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
import 'package:yaru/yaru.dart';

class WelcomePage extends ConsumerStatefulWidget with ProvisioningPage {
  const WelcomePage({super.key});

  @override
  Future<bool> load(BuildContext context, WidgetRef ref) =>
      ref.read(welcomeModelProvider).init();

  @override
  ConsumerState<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends ConsumerState<WelcomePage> {
  bool _showWhatsNew = false;

  @override
  Widget build(BuildContext context) {
    final l10n = WelcomeLocalizations.of(context);
    final product = ref.watch(welcomeModelProvider).productInfo.toString();
    final theme =
        MediaQuery.highContrastOf(context) ? yaruHighContrastDark : yaruDark;

    return Theme(
      data: theme,
      child: WelcomeBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                top: kWizardSpacing * 2,
                bottom: kWizardSpacing,
              ),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    WelcomeMascot(compact: _showWhatsNew),
                    const SizedBox(height: kWizardSpacing / 2),
                    if (_showWhatsNew)
                      WelcomeWhatsNew(
                        product: product,
                        onBack: () => setState(() => _showWhatsNew = false),
                      )
                    else
                      WelcomeHome(
                        product: product,
                        onSeeWhatsNew: () =>
                            setState(() => _showWhatsNew = true),
                      ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: WizardBar(
            showPageIndicator: false,
            trailing: [
              NextWizardButton(label: l10n.welcomeStart),
            ],
          ),
        ),
      ),
    );
  }
}
