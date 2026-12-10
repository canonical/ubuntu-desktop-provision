import 'package:flutter/material.dart';
import 'package:yaru/yaru.dart';

/// The accent colors exposed by GNOME's `org.gnome.desktop.interface`
/// `accent-color` key.
enum AppearanceAccent {
  blue(YaruVariant.blue),
  teal(YaruVariant.adwaitaTeal),
  green(YaruVariant.adwaitaGreen),
  yellow(YaruVariant.adwaitaYellow),
  orange(YaruVariant.orange),
  red(YaruVariant.red),
  pink(YaruVariant.magenta),
  purple(YaruVariant.purple),
  slate(YaruVariant.adwaitaSlate),
  brown(YaruVariant.wartyBrown);

  const AppearanceAccent(this.variant);

  final YaruVariant variant;

  Color get color => variant.color;
}
