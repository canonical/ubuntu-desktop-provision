import 'package:yaru/yaru.dart';

/// The aspect ratio of the style previews.
const kAppearancePreviewAspectRatio = 16 / 10;

/// The gap between the main sections of the appearance page.
const kAppearanceSectionSpacing = 24.0;

/// The gap between a style preview and its selection border.
const kAppearanceStyleSelectionGap = 3.0;

/// The width of a selected style preview border.
const kAppearanceStyleSelectionWidth = 2.0;

/// The size of the radio indicator next to a style label.
const kAppearanceStyleIndicatorSize = 16.0;

/// The width of the selected radio indicator ring.
const kAppearanceStyleIndicatorWidth = 5.0;

/// The size of an accent colour swatch.
const kAppearanceAccentSwatchSize = 32.0;

/// The gap between accent colour swatches.
const kAppearanceAccentSwatchGap = 12.0;

/// The width of the selected accent colour swatch ring.
const kAppearanceAccentSwatchSelectionWidth = 2.0;

/// The gap between an accent colour swatch and its selection ring.
const kAppearanceAccentSwatchSelectionGap = 2.0;

/// The size of the check mark inside an accent colour swatch.
const kAppearanceAccentSwatchIconSize = 16.0;

/// The duration of the selection animations on the appearance page.
const kAppearanceSelectionAnimationDuration = Duration(milliseconds: 150);

/// The accent colours offered on the appearance page.
///
/// Yaru also exposes additional accent variants; the appearance page only
/// offers the ten Ubuntu accent colours from the design.
const kAppearanceAccents = <YaruVariant>[
  YaruVariant.orange,
  YaruVariant.bark,
  YaruVariant.sage,
  YaruVariant.olive,
  YaruVariant.viridian,
  YaruVariant.prussianGreen,
  YaruVariant.blue,
  YaruVariant.purple,
  YaruVariant.magenta,
  YaruVariant.red,
];
