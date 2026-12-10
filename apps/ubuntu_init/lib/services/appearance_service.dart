// ignore_for_file: avoid_catches_without_on_clauses

import 'package:dbus/dbus.dart';
import 'package:gsettings/gsettings.dart';
import 'package:meta/meta.dart';
import 'package:ubuntu_logger/ubuntu_logger.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

final _log = Logger('appearance_service');

/// The system appearance style.
enum AppearanceStyle {
  /// GNOME's default style: apps choose their own light or dark preference.
  defaultStyle,

  /// Force the dark style.
  dark,
}

/// The current system appearance.
typedef AppearanceSettings = ({AppearanceStyle style, String? accent});

/// An interface for managing the system appearance.
abstract class AppearanceService {
  /// Returns the current appearance style.
  Future<AppearanceStyle> getStyle();

  /// Applies an [style].
  Future<void> setStyle(AppearanceStyle style);

  /// Returns the current accent.
  Future<String?> getAccent();

  /// Applies an [accent].
  Future<void> setAccent(String accent);

  /// Closes the service and releases any resources.
  Future<void> close();
}

/// An appearance service that can report changes made outside the app.
abstract interface class AppearanceChangeSource {
  /// Emits when the system accent or style changes.
  Stream<AppearanceSettings> get appearanceChanged;
}

class GtkAppearanceService
    implements AppearanceService, AppearanceChangeSource {
  GtkAppearanceService({GSettings? settings})
      : settings = settings ??
            createService<GSettings, String>('org.gnome.desktop.interface');

  @protected
  final GSettings settings;

  @override
  Future<AppearanceStyle> getStyle() async {
    try {
      final scheme =
          await settings.get('color-scheme').then((v) => v.asString());
      return scheme.endsWith('dark')
          ? AppearanceStyle.dark
          : AppearanceStyle.defaultStyle;
    } catch (e) {
      _log.error('Error getting appearance style: $e');
      return AppearanceStyle.defaultStyle;
    }
  }

  @override
  Future<void> setStyle(AppearanceStyle style) async {
    try {
      await settings.set(
        'color-scheme',
        DBusString(
          style == AppearanceStyle.dark ? 'prefer-dark' : 'default',
        ),
      );
      await _syncThemes();
    } catch (e) {
      _log.error('Error setting appearance style: $e');
    }
  }

  @override
  Stream<AppearanceSettings> get appearanceChanged {
    return settings.keysChanged
        .where(
          (keys) =>
              keys.contains('accent-color') || keys.contains('color-scheme'),
        )
        .asyncMap(
          (_) async => (
            style: await getStyle(),
            accent: await getAccent(),
          ),
        );
  }

  @override
  Future<String?> getAccent() async {
    try {
      final accent =
          await settings.get('accent-color').then((v) => v.asString());
      return accent.isEmpty ? null : accent;
    } catch (e) {
      _log.error('Error getting accent color: $e');
      return null;
    }
  }

  @override
  Future<void> setAccent(String accent) async {
    try {
      await settings.set('accent-color', DBusString(accent));
      await _syncThemes();
    } catch (e) {
      _log.error('Error setting accent color: $e');
    }
  }

  Future<void> _syncThemes() async {
    try {
      final accent = await getAccent() ?? 'orange';
      final style = await getStyle();
      final accentSuffix = _accentThemeSuffix(accent);
      final theme = [
        'Yaru',
        if (accentSuffix != null) '-$accentSuffix',
        if (style == AppearanceStyle.dark) '-dark',
      ].join();

      final currentTheme =
          await settings.get('gtk-theme').then((v) => v.asString());
      if (currentTheme != theme) {
        await settings.set('gtk-theme', DBusString(theme));
      }

      final currentIconTheme =
          await settings.get('icon-theme').then((v) => v.asString());
      if (currentIconTheme.startsWith('Yaru') && currentIconTheme != theme) {
        await settings.set('icon-theme', DBusString(theme));
      }
    } catch (e) {
      _log.error('Error syncing Yaru themes: $e');
    }
  }

  String? _accentThemeSuffix(String accent) {
    return switch (accent) {
      'orange' || 'default' || '' => null,
      'green' => 'olive',
      'teal' => 'prussiangreen',
      'slate' => 'sage',
      'pink' => 'magenta',
      'brown' => 'wartybrown',
      _ => accent,
    };
  }

  @override
  Future<void> close() => settings.close();
}
