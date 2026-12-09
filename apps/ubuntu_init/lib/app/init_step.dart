import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_init/ubuntu_init.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';
import 'package:ubuntu_utils/ubuntu_utils.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';

enum InitStep with RouteName {
  welcome(WelcomePage.new, hasPrevious: false),
  appearance(AppearancePage.new, allowedToHide: true),
  locale(LocalePage.new),
  accessibility(AccessibilityPage.new, allowedToHide: true),
  keyboard(KeyboardPage.new),
  network(NetworkPage.new),
  eula(EulaPage.new, allowedToHide: true),
  identity(IdentityPage.new),
  ubuntuProOnboarding(UbuntuProOnboardingPage.new, allowedToHide: true),
  ubuntuPro(UbuntuProPage.new, discreteStep: false),
  ubuntuProSuccess(
    UbuntuProSuccessAttachPage.new,
    hasPrevious: false,
    discreteStep: false,
  ),
  timezone(TimezonePage.new, hasPrevious: false),
  telemetry(TelemetryPage.new, hasPrevious: false),
  error(_errorPageFactory, wizardStep: false, discreteStep: false);

  const InitStep(
    this.pageFactory, {
    this.hasPrevious = true,
    this.discreteStep = true,
    this.wizardStep = true,
    // ignore: unused_element
    this.allowedToHide = false,
  });

  final ProvisioningPage Function() pageFactory;

  /// Whether the page can go back to a previous page.
  final bool hasPrevious;

  /// If this is true the page is handled separately from the wizard steps.
  final bool wizardStep;

  /// If this is true the page has its own step in the wizard progress bar.
  final bool discreteStep;

  /// Whether the page can be hidden.
  final bool allowedToHide;

  WizardRoute toRoute(BuildContext context, WidgetRef ref) {
    final page = pageFactory();
    return WizardRoute(
      builder: (_) => page,
      userData: WizardRouteData(
        step: values.indexOf(this),
        hasPrevious: hasPrevious,
      ),
      onLoad: (_) => page.load(context, ref),
    );
  }

  static InitStep? fromName(String name) {
    return values.firstWhereOrNull((e) => e.name == name);
  }

  static Iterable<String> get allowedToHideKeys =>
      values.where((e) => e.allowedToHide).map((e) => e.name);
}

enum WelcomeStep with RouteName {
  welcome(_existingUserWelcomePage);

  const WelcomeStep(this.pageFactory);

  final ProvisioningPage Function() pageFactory;

  WizardRoute toRoute(
    BuildContext context,
    WidgetRef ref, {
    WizardRouteCallback? onNext,
  }) {
    final page = pageFactory();
    final index = values.indexOf(this);
    return WizardRoute(
      builder: (_) => page,
      userData: WizardRouteData(
        step: index,
        hasPrevious: index > 0,
        hasNext: index < values.length - 1,
      ),
      onLoad: (_) => page.load(context, ref),
      onNext: onNext,
    );
  }

  static WelcomeStep? fromName(String name) {
    return values.firstWhereOrNull((e) => e.name == name);
  }
}

ProvisioningPage _existingUserWelcomePage() {
  return const WelcomePage(mode: WelcomeMode.existingUser);
}

ProvisioningPage _errorPageFactory() {
  return const ErrorPage(allowRestart: false);
}
