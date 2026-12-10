import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:ubuntu_init/pages/appearance/appearance_model.dart';
import 'package:ubuntu_init/services.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

import 'test_appearance.dart';

void main() {
  test('init reads the current accent and style', () async {
    final service = MockAppearanceService();
    when(service.getAccent()).thenAnswer((_) async => 'blue');
    when(service.getStyle())
        .thenAnswer((_) async => AppearanceStyle.defaultStyle);
    registerMockService<AppearanceService>(service);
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
    verify(service.getAccent()).called(1);
    verify(service.getStyle()).called(1);
  });

  test('init reads a dark style', () async {
    final service = MockAppearanceService();
    when(service.getAccent()).thenAnswer((_) async => 'orange');
    when(service.getStyle()).thenAnswer((_) async => AppearanceStyle.dark);
    registerMockService<AppearanceService>(service);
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

  test('init falls back to orange for an unknown accent', () async {
    final service = MockAppearanceService();
    when(service.getAccent()).thenAnswer((_) async => 'chartreuse');
    when(service.getStyle())
        .thenAnswer((_) async => AppearanceStyle.defaultStyle);
    registerMockService<AppearanceService>(service);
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
}
