import 'package:flutter/material.dart';
import 'package:ubuntu_widgets/ubuntu_widgets.dart';
import 'package:ubuntu_wizard/src/wizard_button.dart';
import 'package:ubuntu_wizard/src/wizard_data.dart';
import 'package:wizard_router/wizard_router.dart';
import 'package:yaru/yaru.dart';

/// The spacing between Continue and Back buttons.
const kWizardBarSpacing = 8.0;

/// Scopes a default step-semantics-label builder to all descendant
/// [WizardBar] widgets that do not provide their own
/// [WizardBar.stepSemanticsLabel].
///
/// Place this above the navigator (or any common ancestor of all [WizardBar]
/// widgets) to apply a localized label without modifying each call site:
/// ```dart
/// WizardBarTheme(
///   stepSemanticsLabel: (step, total) =>
///       l10n.stepIndicatorLabel(step, total),
///   child: ...,
/// )
/// ```
class WizardBarTheme extends InheritedWidget {
  const WizardBarTheme({
    required this.stepSemanticsLabel,
    required super.child,
    super.key,
  });

  /// Builder that returns a semantic label for the step indicator.
  ///
  /// Applied to all descendant [WizardBar] widgets that have no per-widget
  /// [WizardBar.stepSemanticsLabel] set.
  final String? Function(int currentStep, int totalSteps) stepSemanticsLabel;

  /// Returns the nearest [WizardBarTheme] ancestor, or `null` if none exists.
  static WizardBarTheme? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<WizardBarTheme>();

  @override
  bool updateShouldNotify(WizardBarTheme oldWidget) =>
      stepSemanticsLabel != oldWidget.stepSemanticsLabel;
}

class WizardBar extends StatefulWidget {
  const WizardBar({
    super.key,
    this.leading,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(
      kYaruPagePadding,
      0,
      kYaruPagePadding,
      kYaruPagePadding,
    ),
    this.showPageIndicator = true,
    this.stepSemanticsLabel,
  });

  final Widget? leading;
  final List<Widget>? trailing;
  final EdgeInsetsGeometry padding;

  /// Whether the step indicator is shown between the leading and trailing
  /// widgets.
  final bool showPageIndicator;

  /// Builder that returns a semantic label for the step indicator.
  ///
  /// When provided, this takes precedence over any [WizardBarTheme] ancestor.
  /// Return `null` to explicitly suppress the semantics label for this bar.
  ///
  /// If omitted (`null`), falls back to the nearest [WizardBarTheme] ancestor.
  final String? Function(int currentStep, int totalSteps)? stepSemanticsLabel;

  @override
  State<WizardBar> createState() => _WizardBarState();
}

class _WizardBarState extends State<WizardBar> {
  Widget? _buildPageIndicator(int? currentStep, int? totalSteps) {
    if (!widget.showPageIndicator ||
        currentStep == null ||
        totalSteps == null) {
      return null;
    }

    final indicator = YaruPageIndicator.builder(
      page: currentStep,
      length: totalSteps,
      itemSizeBuilder: (index, selectedIndex, length) =>
          Size.square(index == selectedIndex ? 12.0 : 8.0),
      layoutDelegate: YaruPageIndicatorSteppedDelegate(baseItemSpacing: 8),
    );

    // If a per-widget builder is provided, use it exclusively (even if it
    // returns null to suppress the label). Otherwise fall back to the
    // inherited WizardBarTheme.
    final String? label;
    if (widget.stepSemanticsLabel != null) {
      // Steps are 0-indexed internally; convert to 1-based for screen readers.
      label = widget.stepSemanticsLabel!.call(currentStep + 1, totalSteps);
    } else {
      label = WizardBarTheme.maybeOf(context)
          ?.stepSemanticsLabel
          .call(currentStep + 1, totalSteps);
    }
    if (label == null) return indicator;

    return FocusBorderFocus(
      descendantsAreFocusable: false,
      child: Semantics(
        key: const ValueKey('wizard-step-indicator'),
        label: label,
        child: ExcludeSemantics(child: indicator),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wizardScope = Wizard.maybeOf(context);
    final wizardData = wizardScope?.wizardData as WizardData?;
    final wizardRouteData = wizardScope?.routeData as WizardRouteData?;
    final totalSteps = wizardData?.totalSteps;
    final currentStep = wizardRouteData?.step;

    return Hero(
      tag: 'wizard-bottom-bar', // keep in place during page transitions
      // Material is required here so that InkWell widgets inside the Hero
      // (e.g. from YaruFocusBorder) can find a Material ancestor when the
      // Hero is placed in the Overlay during page-transition animations.
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          margin: widget.padding,
          constraints: BoxConstraints(maxHeight: kPushButtonSize.height),
          child: NavigationToolbar(
            leading: widget.leading,
            middle: _buildPageIndicator(currentStep, totalSteps),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: widget.trailing?.withSpacing(kWizardBarSpacing) ?? [],
            ),
          ),
        ),
      ),
    );
  }
}

extension on Iterable<Widget> {
  List<Widget> withSpacing(double spacing) {
    return expand((item) sync* {
      yield SizedBox(width: spacing);
      yield item;
    }).skip(1).toList();
  }
}
