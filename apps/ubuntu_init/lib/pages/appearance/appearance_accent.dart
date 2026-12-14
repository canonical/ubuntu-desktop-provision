import 'package:flutter/material.dart';
import 'package:yaru/yaru.dart';

/// The accent colors exposed by GNOME's `org.gnome.desktop.interface`
/// `accent-color` key.
enum AppearanceAccent {
  blue(YaruVariant.blue, YaruVariant.blue, 'blue'),
  teal(YaruVariant.adwaitaTeal, YaruVariant.prussianGreen, 'prussiangreen'),
  green(YaruVariant.adwaitaGreen, YaruVariant.olive, 'olive'),
  yellow(YaruVariant.adwaitaYellow, YaruVariant.adwaitaYellow, 'yellow'),
  orange(YaruVariant.orange, YaruVariant.orange, null),
  red(YaruVariant.red, YaruVariant.red, 'red'),
  pink(YaruVariant.magenta, YaruVariant.magenta, 'magenta'),
  purple(YaruVariant.purple, YaruVariant.purple, 'purple'),
  slate(YaruVariant.adwaitaSlate, YaruVariant.sage, 'sage'),
  brown(YaruVariant.wartyBrown, YaruVariant.wartyBrown, 'wartybrown');

  const AppearanceAccent(
    this.variant,
    this.previewVariant,
    this.themeSuffix,
  );

  /// The GNOME accent variant used by the swatches.
  final YaruVariant variant;

  /// The Yaru variant used by the preview.
  final YaruVariant previewVariant;

  /// The Yaru GTK and icon theme suffix, if the default theme has no suffix.
  final String? themeSuffix;

  Color get color => variant.color;
}
