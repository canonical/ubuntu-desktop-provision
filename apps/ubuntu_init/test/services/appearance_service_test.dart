import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gsettings/gsettings.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ubuntu_init/services/appearance_service.dart';

import 'appearance_service_test.mocks.dart';

@GenerateMocks([GSettings])
void main() {
  test('default and dark styles via gsettings', () async {
    final settings = MockGSettings();
    when(settings.set(any, any)).thenAnswer((_) async {});

    final service = GtkAppearanceService(settings: settings);

    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-dark'));
    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-dark'));

    expect(await service.getStyle(), AppearanceStyle.dark);

    await service.setStyle(AppearanceStyle.defaultStyle);
    verifyInOrder([
      settings.set('gtk-theme', const DBusString('Yaru')),
      settings.set('color-scheme', const DBusString('default')),
    ]);

    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('default'));
    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru'));

    expect(await service.getStyle(), AppearanceStyle.defaultStyle);

    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('prefer-light'));
    expect(await service.getStyle(), AppearanceStyle.defaultStyle);

    when(settings.get('color-scheme'))
        .thenAnswer((_) async => const DBusString('default'));

    await service.setStyle(AppearanceStyle.dark);
    verifyInOrder([
      settings.set('gtk-theme', const DBusString('Yaru-dark')),
      settings.set('color-scheme', const DBusString('prefer-dark')),
    ]);
  });

  test('accent color via gsettings', () async {
    final settings = MockGSettings();
    when(settings.set('gtk-theme', any)).thenAnswer((_) async {});

    final service = GtkAppearanceService(settings: settings);

    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-dark'));

    expect(await service.getAccent(), isNull);

    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Yaru-red-dark'));

    expect(await service.getAccent(), 'red');

    await service.setAccent('prussianGreen');
    verify(
      settings.set(
        'gtk-theme',
        const DBusString('Yaru-prussiangreen-dark'),
      ),
    ).called(1);

    when(settings.get('gtk-theme'))
        .thenAnswer((_) async => const DBusString('Any-red'));

    expect(await service.getAccent(), 'red');

    await service.setAccent('prussianGreen');
    verify(settings.set('gtk-theme', const DBusString('Any-prussiangreen')))
        .called(1);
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
