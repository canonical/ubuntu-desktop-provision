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

/// An interface for managing the system appearance.
abstract class AppearanceService {
  /// Returns the current appearance style.
  Future<AppearanceStyle> getStyle();

  /// Applies an [style].
  Future<void> setStyle(AppearanceStyle style);

  /// Returns the current accent.
  Future<String?> getAccent();

  /// Applies an [accent].
  Future<void> setAccent(String? accent);

  /// Closes the service and releases any resources.
  Future<void> close();
}

class GtkAppearanceService implements AppearanceService {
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
      return scheme.hasSuffix('dark')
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
      final theme = await settings.get('gtk-theme').then((v) => v.asString());
      switch (style) {
        case AppearanceStyle.dark:
          await settings.set('gtk-theme', DBusString(theme.addSuffix('dark')));
          await settings.set('color-scheme', const DBusString('prefer-dark'));
          break;
        case AppearanceStyle.defaultStyle:
          await settings.set(
            'gtk-theme',
            DBusString(theme.removeSuffix('dark')),
          );
          await settings.set('color-scheme', const DBusString('default'));
          break;
      }
    } catch (e) {
      _log.error('Error setting appearance style: $e');
    }
  }

  @override
  Future<String?> getAccent() async {
    try {
      final theme = await settings.get('gtk-theme').then((v) => v.asString());
      final parts = theme.removeSuffix('dark').split('-');
      return parts.length > 1 ? parts[1] : null;
    } catch (e) {
      _log.error('Error getting accent color: $e');
      return null;
    }
  }

  @override
  Future<void> setAccent(String? accent) async {
    try {
      final theme = await settings.get('gtk-theme').then((v) => v.asString());
      final value = [
        theme.getPrefix(),
        if (accent?.isNotEmpty ?? false) accent!.toLowerCase(),
        if (theme.hasSuffix('dark')) 'dark',
      ].join('-');
      await settings.set('gtk-theme', DBusString(value));
    } catch (e) {
      _log.error('Error setting accent color: $e');
    }
  }

  @override
  Future<void> close() => settings.close();
}

extension on String {
  String getPrefix() => split('-').first;

  bool hasSuffix(String suffix) => endsWith('-$suffix');

  String addSuffix(String suffix) {
    if (hasSuffix(suffix)) return this;
    return '$this-$suffix';
  }

  String removeSuffix(String suffix) {
    if (!hasSuffix(suffix)) return this;
    return substring(0, length - suffix.length - 1);
  }
}
