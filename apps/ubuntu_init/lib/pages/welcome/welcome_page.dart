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
const _welcomeHorizontalPadding = 40.0;

enum WelcomeMode { firstBoot, existingUser }

class WelcomePage extends ConsumerStatefulWidget with ProvisioningPage {
  const WelcomePage({
    this.mode = WelcomeMode.firstBoot,
    super.key,
  });

  final WelcomeMode mode;

  @override
  Future<bool> load(BuildContext context, WidgetRef ref) =>
      ref.read(welcomeModelProvider.notifier).init();

  @override
  ConsumerState<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends ConsumerState<WelcomePage> {
  final _mascotKey = GlobalKey<WelcomeMascotState>();
  final _homeTitleFocusNode = FocusNode();
  final _whatsNewTitleFocusNode = FocusNode();
  final _seeWhatsNewFocusNode = FocusNode();
  bool _showWhatsNew = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _homeTitleFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _homeTitleFocusNode.dispose();
    _whatsNewTitleFocusNode.dispose();
    _seeWhatsNewFocusNode.dispose();
    super.dispose();
  }

  void _finishIntro() {
    ref.read(welcomeModelProvider.notifier).markIntroPlayed();
    _mascotKey.currentState?.finish();
  }

  void _showWhatsNewPane() {
    setState(() => _showWhatsNew = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _whatsNewTitleFocusNode.requestFocus();
    });
  }

  void _showWelcome() {
    setState(() => _showWhatsNew = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _seeWhatsNewFocusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = WelcomeLocalizations.of(context);
    final welcomeState = ref.watch(welcomeModelProvider);
    final product = welcomeState.productInfo.toString();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final transitionDuration =
        reduceMotion ? Duration.zero : _welcomeTransitionDuration;
    final yaruTheme = YaruTheme.maybeOf(context) ?? const YaruThemeData();
    final isExistingUser = widget.mode == WelcomeMode.existingUser;

    return YaruTheme(
      data: yaruTheme.copyWith(themeMode: ThemeMode.dark),
      child: Builder(
        builder: (context) => Theme(
          data: Theme.of(context).customize(),
          child: WelcomeBackground(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Scaffold(
                  backgroundColor: Colors.transparent,
                  body: SafeArea(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(
                        top: kWizardSpacing * 2,
                        bottom: kWizardSpacing,
                        left: _welcomeHorizontalPadding,
                        right: _welcomeHorizontalPadding,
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
                                  played: welcomeState.introPlayed,
                                ),
                              ),
                            ),
                            const SizedBox(height: kWizardSpacing / 2),
                            _WelcomeContentReveal(
                              child: isExistingUser
                                  ? WelcomeExistingUser(
                                      product: product,
                                      titleFocusNode: _homeTitleFocusNode,
                                    )
                                  : Stack(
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
                                            onSeeWhatsNew: _showWhatsNewPane,
                                            titleFocusNode: _homeTitleFocusNode,
                                            seeWhatsNewFocusNode:
                                                _seeWhatsNewFocusNode,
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
                                            onBack: _showWelcome,
                                            titleFocusNode:
                                                _whatsNewTitleFocusNode,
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
                        label: isExistingUser ? null : l10n.welcomeStart,
                        onNext: _finishIntro,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: kYaruTitleBarHeight,
                  // The window is intentionally headless; keep a transparent
                  // drag area so the frameless window can still be moved.
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onPanStart: (_) => YaruWindow.drag(context),
                    child: const SizedBox.expand(),
                  ),
                ),
              ],
            ),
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
