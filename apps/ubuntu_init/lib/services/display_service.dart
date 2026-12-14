// ignore_for_file: avoid_catches_without_on_clauses

import 'dart:ffi';
import 'dart:io';

import 'package:meta/meta.dart';
import 'package:stdlibc/stdlibc.dart';
import 'package:ubuntu_logger/ubuntu_logger.dart';

final _log = Logger('display_service');

/// An interface for querying properties of the connected displays.
abstract class DisplayService {
  /// Returns whether an OLED panel is detected.
  Future<bool> hasOledDisplay();
}

class DrmDisplayService implements DisplayService {
  DrmDisplayService({@visibleForTesting bool Function()? probe})
      : _probe = probe ?? _hasOledPanel;

  final bool Function() _probe;
  bool? _hasOledDisplay;

  @override
  Future<bool> hasOledDisplay() async {
    return _hasOledDisplay ??= _probe();
  }
}

const _maxDrmCards = 16;
const _drmPropertyNameLength = 32;

/// DRM connection state for a connected connector.
@visibleForTesting
const drmModeConnected = 1;

/// DRM panel type value for an OLED panel.
@visibleForTesting
const drmModePanelTypeOled = 1;

/// DRM connector property indicating the panel type.
@visibleForTesting
const drmPanelTypeProperty = 'panel_type';

/// A property attached to a DRM connector.
@visibleForTesting
class DrmPropertyInfo {
  const DrmPropertyInfo({required this.name, required this.value});

  /// The NUL-padded property name bytes.
  final List<int> name;

  /// The raw property value.
  final int value;
}

/// A DRM connector and its properties.
@visibleForTesting
class DrmConnectorInfo {
  const DrmConnectorInfo({required this.connection, required this.properties});

  /// The DRM connection state.
  final int connection;

  /// The connector properties.
  final List<DrmPropertyInfo> properties;
}

/// Returns whether [name] is exactly the NUL-terminated [expected] string.
@visibleForTesting
bool hasDrmPropertyName(Iterable<int> name, String expected) {
  var index = 0;
  for (final byte in name) {
    if (index < expected.length) {
      if (byte != expected.codeUnitAt(index)) {
        return false;
      }
    } else {
      return byte == 0;
    }
    index++;
  }
  return false;
}

/// Returns whether any connected connector has an OLED panel type property.
@visibleForTesting
bool hasOledConnector(Iterable<DrmConnectorInfo> connectors) {
  for (final connector in connectors) {
    if (connector.connection != drmModeConnected) {
      continue;
    }
    for (final property in connector.properties) {
      if (property.value == drmModePanelTypeOled &&
          hasDrmPropertyName(property.name, drmPanelTypeProperty)) {
        return true;
      }
    }
  }
  return false;
}

/// The native size of libdrm's `drmModeRes`.
@visibleForTesting
int get drmModeResSize => sizeOf<_DrmModeRes>();

/// The native size of libdrm's `drmModeConnector`.
@visibleForTesting
int get drmModeConnectorSize => sizeOf<_DrmModeConnector>();

/// The native size of libdrm's `drmModePropertyRes`.
@visibleForTesting
int get drmModePropertySize => sizeOf<_DrmModeProperty>();

bool _hasOledPanel() {
  if (!Platform.isLinux) {
    return false;
  }

  try {
    final drm = _DrmLibrary.tryOpen();
    if (drm == null) {
      return false;
    }

    for (var i = 0; i < _maxDrmCards; i++) {
      final fd = open('/dev/dri/card$i', flags: O_RDWR | O_CLOEXEC);
      if (fd < 0) {
        continue;
      }

      try {
        if (_cardHasOledPanel(drm, fd)) {
          return true;
        }
      } finally {
        close(fd);
      }
    }
  } catch (e) {
    _log.error('Error detecting OLED panel: $e');
  }

  return false;
}

List<int> _readPropertyName(Array<Uint8> name) {
  return [for (var i = 0; i < _drmPropertyNameLength; i++) name[i]];
}

bool _cardHasOledPanel(_DrmLibrary drm, int fd) {
  return hasOledConnector(_readConnectors(drm, fd));
}

List<DrmConnectorInfo> _readConnectors(_DrmLibrary drm, int fd) {
  final resources = drm.getResources(fd);
  if (resources == nullptr) {
    return const [];
  }

  try {
    final connectorCount = resources.ref.countConnectors;
    final connectors = resources.ref.connectors;
    if (connectors == nullptr) {
      return const [];
    }

    final result = <DrmConnectorInfo>[];
    for (var i = 0; i < connectorCount; i++) {
      final connector = drm.getConnector(fd, connectors[i]);
      if (connector == nullptr) {
        continue;
      }

      try {
        final connection = connector.ref.connection;
        final properties = <DrmPropertyInfo>[];
        if (connection == drmModeConnected) {
          final propertyCount = connector.ref.countProps;
          final props = connector.ref.props;
          final propertyValues = connector.ref.propValues;
          if (props != nullptr && propertyValues != nullptr) {
            for (var j = 0; j < propertyCount; j++) {
              final property = drm.getProperty(fd, props[j]);
              if (property == nullptr) {
                continue;
              }

              try {
                properties.add(
                  DrmPropertyInfo(
                    name: _readPropertyName(property.ref.name),
                    value: propertyValues[j],
                  ),
                );
              } finally {
                drm.freeProperty(property);
              }
            }
          }
        }
        result.add(
          DrmConnectorInfo(
            connection: connection,
            properties: properties,
          ),
        );
      } finally {
        drm.freeConnector(connector);
      }
    }
    return result;
  } finally {
    drm.freeResources(resources);
  }
}

final class _DrmModeRes extends Struct {
  @Int32()
  external int countFbs;

  external Pointer<Uint32> fbs;

  @Int32()
  external int countCrtcs;

  external Pointer<Uint32> crtcs;

  @Int32()
  external int countConnectors;

  external Pointer<Uint32> connectors;

  @Int32()
  external int countEncoders;

  external Pointer<Uint32> encoders;

  @Uint32()
  external int minWidth;

  @Uint32()
  external int maxWidth;

  @Uint32()
  external int minHeight;

  @Uint32()
  external int maxHeight;
}

final class _DrmModeConnector extends Struct {
  @Uint32()
  external int connectorId;

  @Uint32()
  external int encoderId;

  @Uint32()
  external int connectorType;

  @Uint32()
  external int connectorTypeId;

  @Int32()
  external int connection;

  @Uint32()
  external int mmWidth;

  @Uint32()
  external int mmHeight;

  @Int32()
  external int subpixel;

  @Int32()
  external int countModes;

  external Pointer<Void> modes;

  @Int32()
  external int countProps;

  external Pointer<Uint32> props;

  external Pointer<Uint64> propValues;

  @Int32()
  external int countEncoders;

  external Pointer<Uint32> encoders;
}

final class _DrmModeProperty extends Struct {
  @Uint32()
  external int propId;

  @Uint32()
  external int flags;

  @Array(32)
  external Array<Uint8> name;

  @Int32()
  external int countValues;

  external Pointer<Uint64> values;

  @Int32()
  external int countEnums;

  external Pointer<Void> enums;

  @Int32()
  external int countBlobs;

  external Pointer<Uint32> blobIds;
}

typedef _DrmModeGetResourcesNative = Pointer<_DrmModeRes> Function(Int32);
typedef _DrmModeGetResources = Pointer<_DrmModeRes> Function(int);
typedef _DrmModeFreeResourcesNative = Void Function(Pointer<_DrmModeRes>);
typedef _DrmModeFreeResources = void Function(Pointer<_DrmModeRes>);
typedef _DrmModeGetConnectorNative = Pointer<_DrmModeConnector> Function(
  Int32,
  Uint32,
);
typedef _DrmModeGetConnector = Pointer<_DrmModeConnector> Function(int, int);
typedef _DrmModeFreeConnectorNative = Void Function(
  Pointer<_DrmModeConnector>,
);
typedef _DrmModeFreeConnector = void Function(Pointer<_DrmModeConnector>);
typedef _DrmModeGetPropertyNative = Pointer<_DrmModeProperty> Function(
  Int32,
  Uint32,
);
typedef _DrmModeGetProperty = Pointer<_DrmModeProperty> Function(int, int);
typedef _DrmModeFreePropertyNative = Void Function(Pointer<_DrmModeProperty>);
typedef _DrmModeFreeProperty = void Function(Pointer<_DrmModeProperty>);

class _DrmLibrary {
  _DrmLibrary(DynamicLibrary library)
      : getResources = library.lookupFunction<_DrmModeGetResourcesNative,
            _DrmModeGetResources>('drmModeGetResources'),
        freeResources = library.lookupFunction<_DrmModeFreeResourcesNative,
            _DrmModeFreeResources>('drmModeFreeResources'),
        getConnector = library.lookupFunction<_DrmModeGetConnectorNative,
            _DrmModeGetConnector>('drmModeGetConnector'),
        freeConnector = library.lookupFunction<_DrmModeFreeConnectorNative,
            _DrmModeFreeConnector>('drmModeFreeConnector'),
        getProperty = library.lookupFunction<_DrmModeGetPropertyNative,
            _DrmModeGetProperty>('drmModeGetProperty'),
        freeProperty = library.lookupFunction<_DrmModeFreePropertyNative,
            _DrmModeFreeProperty>('drmModeFreeProperty');

  static _DrmLibrary? tryOpen() {
    try {
      return _DrmLibrary(DynamicLibrary.open('libdrm.so.2'));
    } catch (e) {
      _log.error('Error loading libdrm: $e');
      return null;
    }
  }

  final _DrmModeGetResources getResources;
  final _DrmModeFreeResources freeResources;
  final _DrmModeGetConnector getConnector;
  final _DrmModeFreeConnector freeConnector;
  final _DrmModeGetProperty getProperty;
  final _DrmModeFreeProperty freeProperty;
}
