import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:ubuntu_init/pages/appearance/appearance_model.dart';
import 'package:ubuntu_init/services.dart';
import 'package:ubuntu_service/ubuntu_service.dart';
import 'package:yaru/yaru.dart';

import 'test_appearance.dart';

void main() {
  test('accent mappings keep GNOME swatches and Yaru themes', () {
    expect(AppearanceAccent.green.variant, YaruVariant.adwaitaGreen);
    expect(AppearanceAccent.teal.variant, YaruVariant.adwaitaTeal);
    expect(AppearanceAccent.slate.variant, YaruVariant.adwaitaSlate);
    expect(AppearanceAccent.pink.variant, YaruVariant.magenta);
    expect(AppearanceAccent.brown.variant, YaruVariant.wartyBrown);

    expect(AppearanceAccent.green.previewVariant, YaruVariant.olive);
    expect(AppearanceAccent.teal.previewVariant, YaruVariant.prussianGreen);
    expect(AppearanceAccent.slate.previewVariant, YaruVariant.sage);

    expect(AppearanceAccent.green.themeSuffix, 'olive');
    expect(AppearanceAccent.teal.themeSuffix, 'prussiangreen');
    expect(AppearanceAccent.slate.themeSuffix, 'sage');
    expect(AppearanceAccent.orange.themeSuffix, isNull);
  });

  test('init reads the current accent and style', () async {
    final service = MockAppearanceService();
    when(service.getAccent()).thenAnswer((_) async => 'blue');
    when(service.getStyle())
        .thenAnswer((_) async => AppearanceStyle.defaultStyle);
    registerMockService<AppearanceService>(service);
    registerMockService<DisplayService>(FakeDisplayService());
    addTearDown(resetAllServices);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(
      await container.read(appearanceModelProvider.notifier).init(),
      isTrue,
    );
    expect(
      container.read(appearanceModelProvider).accent,
      AppearanceAccent.blue,
    );
    expect(
      container.read(appearanceModelProvider).style,
      AppearanceStyle.defaultStyle,
    );
    expect(
      container.read(appearanceModelProvider).hasOledDisplay,
      isFalse,
    );
    verify(service.getAccent()).called(1);
    verify(service.getStyle()).called(1);
  });

  test('init reads a dark style', () async {
    final service = MockAppearanceService();
    when(service.getAccent()).thenAnswer((_) async => 'orange');
    when(service.getStyle()).thenAnswer((_) async => AppearanceStyle.dark);
    registerMockService<AppearanceService>(service);
    registerMockService<DisplayService>(FakeDisplayService());
    addTearDown(resetAllServices);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(appearanceModelProvider.notifier).init();
    expect(
      container.read(appearanceModelProvider).style,
      AppearanceStyle.dark,
    );
    verify(service.getStyle()).called(1);
  });

  test('init detects an OLED display', () async {
    final service = MockAppearanceService();
    when(service.getAccent()).thenAnswer((_) async => 'orange');
    when(service.getStyle())
        .thenAnswer((_) async => AppearanceStyle.defaultStyle);
    registerMockService<AppearanceService>(service);
    registerMockService<DisplayService>(
      FakeDisplayService(hasOledDisplay: true),
    );
    addTearDown(resetAllServices);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(appearanceModelProvider.notifier).init();
    expect(
      container.read(appearanceModelProvider).hasOledDisplay,
      isTrue,
    );
  });

  test('init falls back to orange for an unknown accent', () async {
    final service = MockAppearanceService();
    when(service.getAccent()).thenAnswer((_) async => 'chartreuse');
    when(service.getStyle())
        .thenAnswer((_) async => AppearanceStyle.defaultStyle);
    registerMockService<AppearanceService>(service);
    registerMockService<DisplayService>(FakeDisplayService());
    addTearDown(resetAllServices);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(appearanceModelProvider.notifier).init();
    expect(
      container.read(appearanceModelProvider).accent,
      AppearanceAccent.orange,
    );
  });

  test('setAccent updates state and applies the accent', () async {
    final service = MockAppearanceService();
    when(service.setAccent(any)).thenAnswer((_) async {});
    registerMockService<AppearanceService>(service);
    addTearDown(resetAllServices);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container
        .read(appearanceModelProvider.notifier)
        .setAccent(AppearanceAccent.blue);

    expect(
      container.read(appearanceModelProvider).accent,
      AppearanceAccent.blue,
    );
    verify(service.setAccent('blue')).called(1);
  });

  test('setStyle updates state and applies the style', () async {
    final service = MockAppearanceService();
    when(service.setStyle(any)).thenAnswer((_) async {});
    registerMockService<AppearanceService>(service);
    addTearDown(resetAllServices);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container
        .read(appearanceModelProvider.notifier)
        .setStyle(AppearanceStyle.dark);

    expect(
      container.read(appearanceModelProvider).style,
      AppearanceStyle.dark,
    );
    verify(service.setStyle(AppearanceStyle.dark)).called(1);
  });

  test('updates when the system appearance changes', () async {
    final service = _FakeAppearanceService();
    addTearDown(service.close);
    registerMockService<AppearanceService>(service);
    addTearDown(resetAllServices);

    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(appearanceModelProvider);

    service.emit((style: AppearanceStyle.dark, accent: 'blue'));
    await pumpEventQueue();

    expect(
      container.read(appearanceModelProvider).style,
      AppearanceStyle.dark,
    );
    expect(
      container.read(appearanceModelProvider).accent,
      AppearanceAccent.blue,
    );
  });
}

class _FakeAppearanceService
    implements AppearanceService, AppearanceChangeSource {
  final _changes = StreamController<AppearanceSettings>.broadcast();

  void emit(AppearanceSettings settings) => _changes.add(settings);

  @override
  Stream<AppearanceSettings> get appearanceChanged => _changes.stream;

  @override
  Future<String?> getAccent() async => null;

  @override
  Future<AppearanceStyle> getStyle() async => AppearanceStyle.defaultStyle;

  @override
  Future<void> setAccent(String accent) async {}

  @override
  Future<void> setStyle(AppearanceStyle style) async {}

  @override
  Future<void> close() => _changes.close();
}
