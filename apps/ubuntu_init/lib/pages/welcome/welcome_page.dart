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
  final _mascotKey = GlobalKey<WelcomeMascotState>();
  bool _showWhatsNew = false;

  void _finishIntro() {
    ref.read(welcomeModelProvider).markIntroPlayed();
    _mascotKey.currentState?.finish();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = WelcomeLocalizations.of(context);
    final model = ref.watch(welcomeModelProvider);
    final product = model.productInfo.toString();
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
                    WelcomeMascot(
                      key: _mascotKey,
                      compact: _showWhatsNew,
                      played: model.introPlayed,
                    ),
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
              NextWizardButton(
                label: l10n.welcomeStart,
                onNext: _finishIntro,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
