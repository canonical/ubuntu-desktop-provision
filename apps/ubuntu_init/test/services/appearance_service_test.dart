import 'dart:async';

import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gsettings/gsettings.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ubuntu_init/services/appearance.dart';
import 'package:ubuntu_init/services/appearance_service.dart';

import 'appearance_service_test.mocks.dart';

@GenerateMocks([GSettings])
void main() {
  test('accent mappings provide Yaru theme suffixes', () {
    expect(AppearanceAccent.green.themeSuffix, 'olive');
    expect(AppearanceAccent.teal.themeSuffix, 'prussiangreen');
    expect(AppearanceAccent.slate.themeSuffix, 'sage');
    expect(AppearanceAccent.pink.themeSuffix, 'magenta');
    expect(AppearanceAccent.brown.themeSuffix, 'wartybrown');
    expect(AppearanceAccent.orange.themeSuffix, isNull);
  });

  test('getStyle reads color-scheme', () async {
    final settings = MockGSettings();
    final service = GtkAppearanceService(settings: settings);

    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-dark'));
    expect(await service.getStyle(), AppearanceStyle.dark);

    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('default'));
    expect(await service.getStyle(), AppearanceStyle.defaultStyle);

    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-light'));
    expect(await service.getStyle(), AppearanceStyle.defaultStyle);
  });

  test('getAccent reads accent-color', () async {
    final settings = MockGSettings();
    final service = GtkAppearanceService(settings: settings);

    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('blue'));
    expect(await service.getAccent(), 'blue');

    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('orange'));
    expect(await service.getAccent(), 'orange');

    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString(''));
    expect(await service.getAccent(), isNull);
  });

  test('appearanceChanged emits when accent or style changes', () async {
    final settings = MockGSettings();
    final keysChanged = StreamController<List<String>>.broadcast();
    addTearDown(keysChanged.close);

    when(settings.keysChanged).thenAnswer((_) => keysChanged.stream);
    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('blue'));
    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-dark'));

    final service = GtkAppearanceService(settings: settings);

    final accentChange = service.appearanceChanged.first;
    keysChanged.add(['accent-color']);
    expect(
      await accentChange,
      (style: AppearanceStyle.dark, accent: 'blue'),
    );

    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('orange'));
    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('default'));

    final styleChange = service.appearanceChanged.first;
    keysChanged.add(['color-scheme']);
    expect(
      await styleChange,
      (style: AppearanceStyle.defaultStyle, accent: 'orange'),
    );
  });

  test('setAccent writes accent-color and syncs Yaru themes', () async {
    final settings = MockGSettings();
    when(settings.set(any, any)).thenAnswer((_) async {});
    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('blue'));
    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-dark'));
    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-dark'));
    when(settings.get('icon-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-dark'));

    final service = GtkAppearanceService(settings: settings);

    await service.setAccent('blue');
    verify(settings.set('accent-color', const DBusString('blue'))).called(1);
    verify(settings.set('gtk-theme', const DBusString('Yaru-blue-dark')))
        .called(1);
    verify(settings.set('icon-theme', const DBusString('Yaru-blue-dark')))
        .called(1);
  });

  test('orange uses the default Yaru theme name', () async {
    final settings = MockGSettings();
    when(settings.set(any, any)).thenAnswer((_) async {});
    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('orange'));
    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-dark'));
    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-dark'));
    when(settings.get('icon-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-dark'));

    final service = GtkAppearanceService(settings: settings);

    await service.setAccent('orange');
    verify(settings.set('accent-color', const DBusString('orange'))).called(1);
    verifyNever(settings.set('gtk-theme', any));
    verifyNever(settings.set('icon-theme', any));
  });

  for (final (accent, theme) in [
    ('green', 'Yaru-olive-dark'),
    ('teal', 'Yaru-prussiangreen-dark'),
    ('slate', 'Yaru-sage-dark'),
  ]) {
    test('$accent maps to $theme', () async {
      final settings = MockGSettings();
      when(settings.set(any, any)).thenAnswer((_) async {});
      when(settings.get('accent-color'))
          .thenAnswer((_) async => DBusString(accent));
      when(settings.get('color-scheme'))
          .thenAnswer((_) async => const DBusString('prefer-dark'));
      when(settings.get('gtk-theme'))
          .thenAnswer((_) async => const DBusString('Yaru-dark'));
      when(settings.get('icon-theme'))
          .thenAnswer((_) async => const DBusString('Yaru-dark'));

      final service = GtkAppearanceService(settings: settings);

      await service.setAccent(accent);
      verify(settings.set('accent-color', DBusString(accent))).called(1);
      verify(settings.set('gtk-theme', DBusString(theme))).called(1);
      verify(settings.set('icon-theme', DBusString(theme))).called(1);
    });
  }

  test('setStyle writes color-scheme and syncs Yaru themes', () async {
    final settings = MockGSettings();
    when(settings.set(any, any)).thenAnswer((_) async {});
    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('blue'));
    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-dark'));
    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-blue'));
    when(settings.get('icon-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-blue'));

    final service = GtkAppearanceService(settings: settings);

    await service.setStyle(AppearanceStyle.dark);
    verify(settings.set('color-scheme', const DBusString('prefer-dark')))
        .called(1);
    verify(settings.set('gtk-theme', const DBusString('Yaru-blue-dark')))
        .called(1);
    verify(settings.set('icon-theme', const DBusString('Yaru-blue-dark')))
        .called(1);
  });

  test('default style removes the dark suffix', () async {
    final settings = MockGSettings();
    when(settings.set(any, any)).thenAnswer((_) async {});
    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('blue'));
    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('default'));
    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-blue-dark'));
    when(settings.get('icon-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-blue-dark'));

    final service = GtkAppearanceService(settings: settings);

    await service.setStyle(AppearanceStyle.defaultStyle);
    verify(settings.set('color-scheme', const DBusString('default'))).called(1);
    verify(settings.set('gtk-theme', const DBusString('Yaru-blue'))).called(1);
    verify(settings.set('icon-theme', const DBusString('Yaru-blue'))).called(1);
  });

  test('does not change a non-Yaru icon theme', () async {
    final settings = MockGSettings();
    when(settings.set(any, any)).thenAnswer((_) async {});
    when(settings.get('accent-color'))
        .thenAnswer((_) async => const DBusString('blue'));
    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-dark'));
    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-dark'));
    when(settings.get('icon-theme'))
        .thenAnswer((_) async => const DBusString('Adwaita'));

    final service = GtkAppearanceService(settings: settings);

    await service.setAccent('blue');
    verify(settings.set('gtk-theme', const DBusString('Yaru-blue-dark')))
        .called(1);
    verifyNever(settings.set('icon-theme', any));
  });

  test('falls back to defaults on gsettings errors', () async {
    final settings = MockGSettings();
    when(settings.get(any)).thenThrow(Exception('get failed'));
    when(settings.set(any, any)).thenThrow(Exception('set failed'));

    final service = GtkAppearanceService(settings: settings);

    expect(await service.getStyle(), AppearanceStyle.defaultStyle);
    expect(await service.getAccent(), isNull);
    await service.setStyle(AppearanceStyle.dark);
    await service.setAccent('blue');
  });

  test('closes settings', () async {
    final settings = MockGSettings();
    when(settings.close()).thenAnswer((_) async {});

    final service = GtkAppearanceService(settings: settings);

    await service.close();
    verify(settings.close()).called(1);
  });
}
