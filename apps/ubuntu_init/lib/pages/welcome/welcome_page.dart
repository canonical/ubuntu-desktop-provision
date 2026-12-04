import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_init/pages/welcome/welcome_model.dart';
import 'package:ubuntu_init/pages/welcome/welcome_widgets.dart';
import 'package:ubuntu_provision/interfaces.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
import 'package:yaru/yaru.dart';

const _welcomeTransitionDuration = Duration(milliseconds: 300);
const _welcomeTransitionCurve = Curves.ease;
const _welcomePaneHiddenOffset = 0.04;
const _welcomeRevealDelay = Duration(milliseconds: 200);
const _welcomeContentRevealDuration = Duration(milliseconds: 500);
const _welcomeContentRevealCurve = Curves.ease;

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
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final transitionDuration =
        reduceMotion ? Duration.zero : _welcomeTransitionDuration;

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
                    AnimatedContainer(
                      duration: transitionDuration,
                      curve: _welcomeTransitionCurve,
                      width: double.infinity,
                      height: _showWhatsNew
                          ? WelcomeMascot.compactSize
                          : WelcomeMascot.size,
                      child: FittedBox(
                        child: WelcomeMascot(
                          key: _mascotKey,
                          played: model.introPlayed,
                        ),
                      ),
                    ),
                    const SizedBox(height: kWizardSpacing / 2),
                    _WelcomeContentReveal(
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          _WelcomePane(
                            visible: !_showWhatsNew,
                            hiddenOffset: const Offset(
                              0,
                              -_welcomePaneHiddenOffset,
                            ),
                            duration: transitionDuration,
                            child: WelcomeHome(
                              product: product,
                              onSeeWhatsNew: () =>
                                  setState(() => _showWhatsNew = true),
                            ),
                          ),
                          _WelcomePane(
                            visible: _showWhatsNew,
                            hiddenOffset: const Offset(
                              0,
                              _welcomePaneHiddenOffset,
                            ),
                            duration: transitionDuration,
                            child: WelcomeWhatsNew(
                              product: product,
                              onBack: () =>
                                  setState(() => _showWhatsNew = false),
                            ),
                          ),
                        ],
                      ),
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

class _WelcomeContentReveal extends StatelessWidget {
  const _WelcomeContentReveal({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;

    final delay = _welcomeRevealDelay;
    final total = delay + _welcomeContentRevealDuration;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      builder: (context, value, child) {
        final delayFraction = delay.inMilliseconds / total.inMilliseconds;
        final progress =
            ((value - delayFraction) / (1 - delayFraction)).clamp(0.0, 1.0);
        return Opacity(
          opacity: _welcomeContentRevealCurve.transform(progress),
          child: child,
        );
      },
      child: child,
    );
  }
}

class _WelcomePane extends StatelessWidget {
  const _WelcomePane({
    required this.visible,
    required this.hiddenOffset,
    required this.duration,
    required this.child,
  });

  final bool visible;
  final Offset hiddenOffset;
  final Duration duration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: ExcludeFocus(
        excluding: !visible,
        child: ExcludeSemantics(
          excluding: !visible,
          child: AnimatedOpacity(
            opacity: visible ? 1 : 0,
            duration: duration,
            curve: _welcomeTransitionCurve,
            child: AnimatedSlide(
              offset: visible ? Offset.zero : hiddenOffset,
              duration: duration,
              curve: _welcomeTransitionCurve,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
