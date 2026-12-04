import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:ubuntu_init/pages/welcome/welcome_l10n.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
import 'package:yaru/yaru.dart';

const _welcomePlanConnectorWidth = 28.0;
const _welcomePlanMaxWidth = 860.0;
const _welcomeWhatsNewContentWidth = 800.0;

const _welcomeStatCardOpacity = 0.08;

/// The dark, full-window background used by the welcome page.
class WelcomeBackground extends StatelessWidget {
  const WelcomeBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    if (colorScheme.isHighContrast) {
      return ColoredBox(color: colorScheme.surface, child: child);
    }

    return ColoredBox(
      color: YaruColors.jet,
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  YaruColors.porcelain.withValues(alpha: 0),
                  YaruColors.porcelain.withValues(alpha: 0.05),
                ],
                stops: const [0.06, 1],
              ),
            ),
          ),
          // The CSS centers a fixed 1720 × 1000 layer behind the window.
          Positioned(
            top: -6,
            left: 0,
            right: 0,
            height: 1000,
            child: OverflowBox(
              minWidth: 1720,
              maxWidth: 1720,
              child: ImageFiltered(
                imageFilter: ui.ImageFilter.blur(sigmaX: 130, sigmaY: 130),
                child: const CustomPaint(painter: _WelcomeGlowPainter()),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _WelcomeGlowPainter extends CustomPainter {
  const _WelcomeGlowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // CSS ellipse: 45% horizontal and 40% vertical radii, centered at 50% 45%.
    final paint = Paint()
      ..shader = ui.Gradient.radial(
        Offset.zero,
        1,
        [
          YaruColors.orange.withValues(alpha: 0.34),
          YaruColors.red.withValues(alpha: 0.20),
          YaruColors.magenta.withValues(alpha: 0.10),
          YaruColors.magenta.withValues(alpha: 0),
        ],
        const [0, 0.32, 0.55, 0.75],
      );
    canvas
      ..save()
      ..translate(size.width * 0.5, size.height * 0.45)
      ..scale(size.width * 0.45, size.height * 0.40)
      ..drawCircle(Offset.zero, 1, paint)
      ..restore();
  }

  @override
  bool shouldRepaint(covariant _WelcomeGlowPainter oldDelegate) => false;
}

/// The mascot animation shown at the top of the welcome page.
class WelcomeMascot extends StatefulWidget {
  const WelcomeMascot({this.played = false, super.key});

  static const size = 300.0;
  static const compactSize = 120.0;

  final bool played;

  @override
  WelcomeMascotState createState() => WelcomeMascotState();
}

class WelcomeMascotState extends State<WelcomeMascot>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this);
  bool _finished = false;

  void finish() {
    _finished = true;
    _controller.stop();
    _controller.value = 1;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onLoaded(LottieComposition composition) {
    if (!mounted) return;

    _controller.duration = composition.duration;
    if (widget.played || _finished || MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: WelcomeMascot.size,
      child: Lottie.asset(
        'assets/mascot-animation.json',
        controller: _controller,
        animate: false,
        onLoaded: _onLoaded,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
      ),
    );
  }
}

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
      fontWeight: FontWeight.w300,
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Focus(
          focusNode: titleFocusNode,
          skipTraversal: true,
          child: Semantics(
            header: true,
            child: Text(
              l10n.welcomePageHeader(product),
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium!.copyWith(
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ),
        const SizedBox(height: kWizardSpacing / 2),
        Text(
          l10n.welcomeLeadIntro,
          textAlign: TextAlign.center,
          style: leadStyle,
        ),
        Text(
          l10n.welcomeLeadPromise,
          textAlign: TextAlign.center,
          style: leadStyle,
        ),
        const SizedBox(height: kWizardSpacing * 2),
        const WelcomePlan(),
        const SizedBox(height: kWizardSpacing * 2),
        WelcomeLink(
          label: l10n.welcomeSeeWhatsNew,
          onPressed: onSeeWhatsNew,
          focusNode: seeWhatsNewFocusNode,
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
    final l10n = WelcomeLocalizations.of(context);

    // TODO: Derive these entries from the active InitStep/PageConfigService
    // pages once the remaining setup steps are finalized.
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _welcomePlanMaxWidth),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _PlanEntry(icon: YaruIcons.log_in, label: l10n.welcomePartAccount),
          const _PlanConnector(),
          _PlanEntry(
            icon: YaruIcons.colors,
            label: l10n.welcomePartPreferences,
          ),
          const _PlanConnector(),
          _PlanEntry(
            icon: YaruIcons.application_bag,
            label: l10n.welcomePartSoftware,
          ),
          const _PlanConnector(),
          _PlanEntry(icon: YaruIcons.folder, label: l10n.welcomePartFiles),
          const _PlanConnector(),
          _PlanEntry(icon: YaruIcons.ok, label: l10n.welcomePartReady),
        ],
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
          style: theme.textTheme.titleSmall!,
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
                style: theme.textTheme.headlineMedium!.copyWith(
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
          const SizedBox(height: kWizardBarSpacing),
          Text(
            l10n.welcomeWhatsNewSubtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w300,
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
            style: theme.textTheme.headlineMedium!.copyWith(
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: kWizardBarSpacing / 2),
          Text(
            description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall!.copyWith(
              fontWeight: FontWeight.w300,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class WelcomeLink extends StatelessWidget {
  const WelcomeLink({
    required this.label,
    required this.onPressed,
    this.focusNode,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextButton(
      onPressed: onPressed,
      focusNode: focusNode,
      style: TextButton.styleFrom(
        foregroundColor: theme.colorScheme.onSurface,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: theme.textTheme.bodyMedium!.copyWith(
          fontWeight: FontWeight.w300,
          decoration: TextDecoration.underline,
        ),
      ),
      child: Text(label),
    );
  }
}
