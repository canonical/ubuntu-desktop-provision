import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ubuntu_init/services/display_service.dart';

void main() {
  test('uses the probe result', () async {
    expect(
      await DrmDisplayService(probe: () => true).hasOledDisplay(),
      isTrue,
    );
    expect(
      await DrmDisplayService(probe: () => false).hasOledDisplay(),
      isFalse,
    );
  });

  test('caches the probe result', () async {
    var calls = 0;
    final service = DrmDisplayService(
      probe: () {
        calls++;
        return true;
      },
    );

    expect(await service.hasOledDisplay(), isTrue);
    expect(await service.hasOledDisplay(), isTrue);
    expect(calls, 1);
  });

  group('hasDrmPropertyName', () {
    test('matches the exact NUL-terminated property name', () {
      expect(hasDrmPropertyName(_drmName('panel_type'), 'panel_type'), isTrue);
    });

    test('rejects different, truncated and longer property names', () {
      expect(hasDrmPropertyName(_drmName('status'), 'panel_type'), isFalse);
      expect(hasDrmPropertyName(_drmName('panel'), 'panel_type'), isFalse);
      expect(
        hasDrmPropertyName(_drmName('panel_type_x'), 'panel_type'),
        isFalse,
      );
      expect(hasDrmPropertyName(const [], 'panel_type'), isFalse);
    });

    test('requires a NUL terminator after the property name', () {
      expect(
        hasDrmPropertyName(
          [..._drmName('panel_type').take(10), 1],
          'panel_type',
        ),
        isFalse,
      );
    });
  });

  group('hasOledConnector', () {
    test('detects a connected OLED connector', () {
      expect(
        hasOledConnector([
          _connector(
            connection: drmModeConnected,
            properties: [
              _property('status', 1),
              _property('panel_type', drmModePanelTypeOled),
            ],
          ),
        ]),
        isTrue,
      );
    });

    test('ignores disconnected OLED connectors', () {
      expect(
        hasOledConnector([
          _connector(
            connection: 2,
            properties: [_property('panel_type', drmModePanelTypeOled)],
          ),
        ]),
        isFalse,
      );
    });

    test('ignores non-OLED panel types', () {
      for (final value in [0, 2, 99]) {
        expect(
          hasOledConnector([
            _connector(
              connection: drmModeConnected,
              properties: [_property('panel_type', value)],
            ),
          ]),
          isFalse,
          reason: 'panel_type=$value should not be treated as OLED',
        );
      }
    });

    test('ignores similarly named properties', () {
      for (final name in ['panel', 'panel_type_x', 'x_panel_type']) {
        expect(
          hasOledConnector([
            _connector(
              connection: drmModeConnected,
              properties: [_property(name, drmModePanelTypeOled)],
            ),
          ]),
          isFalse,
          reason: '$name should not match panel_type',
        );
      }
    });

    test('handles empty connector and property lists', () {
      expect(hasOledConnector(const []), isFalse);
      expect(
        hasOledConnector([
          _connector(connection: drmModeConnected, properties: const []),
        ]),
        isFalse,
      );
    });

    test('continues after non-OLED connectors', () {
      expect(
        hasOledConnector([
          _connector(
            connection: drmModeConnected,
            properties: [_property('panel_type', 0)],
          ),
          _connector(
            connection: drmModeConnected,
            properties: [_property('panel_type', drmModePanelTypeOled)],
          ),
        ]),
        isTrue,
      );
    });
  });

  test('libdrm struct layouts match the 64-bit ABI', () {
    if (sizeOf<Pointer<Void>>() != 8) {
      return;
    }
    expect(drmModeResSize, 80);
    expect(drmModeConnectorSize, 88);
    expect(drmModePropertySize, 88);
  });

  test(
    'libdrm.so.2 is loadable on Linux',
    () {
      expect(
        () => DynamicLibrary.open('libdrm.so.2'),
        returnsNormally,
      );
    },
    skip: Platform.isLinux ? null : 'Linux only',
  );

  test(
    'real DRM probe completes on Linux',
    () async {
      final result = await DrmDisplayService().hasOledDisplay();
      expect(result, isA<bool>());
    },
    skip: Platform.isLinux ? null : 'Linux only',
  );
}

List<int> _drmName(String name) {
  final bytes = List<int>.filled(32, 0);
  for (var i = 0; i < name.length && i < bytes.length - 1; i++) {
    bytes[i] = name.codeUnitAt(i);
  }
  return bytes;
}

DrmPropertyInfo _property(String name, int value) {
  return DrmPropertyInfo(name: _drmName(name), value: value);
}

DrmConnectorInfo _connector({
  required int connection,
  required List<DrmPropertyInfo> properties,
}) {
  return DrmConnectorInfo(connection: connection, properties: properties);
}
