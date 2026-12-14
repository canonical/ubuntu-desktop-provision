import 'package:flutter/material.dart';
import 'package:ubuntu_init/services/appearance.dart';
import 'package:yaru/yaru.dart';

export 'package:ubuntu_init/services/appearance.dart' show AppearanceAccent;

/// Presentational properties for [AppearanceAccent].
extension AppearanceAccentPresentation on AppearanceAccent {
  /// The GNOME accent variant used by the swatches.
  YaruVariant get variant => switch (this) {
        AppearanceAccent.blue => YaruVariant.blue,
        AppearanceAccent.teal => YaruVariant.adwaitaTeal,
        AppearanceAccent.green => YaruVariant.adwaitaGreen,
        AppearanceAccent.yellow => YaruVariant.adwaitaYellow,
        AppearanceAccent.orange => YaruVariant.orange,
        AppearanceAccent.red => YaruVariant.red,
        AppearanceAccent.pink => YaruVariant.magenta,
        AppearanceAccent.purple => YaruVariant.purple,
        AppearanceAccent.slate => YaruVariant.adwaitaSlate,
        AppearanceAccent.brown => YaruVariant.wartyBrown,
      };

  /// The Yaru variant used by the preview.
  YaruVariant get previewVariant => switch (this) {
        AppearanceAccent.blue => YaruVariant.blue,
        AppearanceAccent.teal => YaruVariant.prussianGreen,
        AppearanceAccent.green => YaruVariant.olive,
        AppearanceAccent.yellow => YaruVariant.adwaitaYellow,
        AppearanceAccent.orange => YaruVariant.orange,
        AppearanceAccent.red => YaruVariant.red,
        AppearanceAccent.pink => YaruVariant.magenta,
        AppearanceAccent.purple => YaruVariant.purple,
        AppearanceAccent.slate => YaruVariant.sage,
        AppearanceAccent.brown => YaruVariant.wartyBrown,
      };

  Color get color => variant.color;
}
