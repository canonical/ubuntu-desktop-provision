import 'package:yaru/yaru.dart';

/// The background colour of a light style preview window.
const kAppearancePreviewWindowLight = YaruColors.porcelain;

/// The background colour of a dark style preview window.
final kAppearancePreviewWindowDark = YaruColors.jet.scale(lightness: 0.018);

/// The title bar colour of a light style preview window.
const kAppearancePreviewTitleBarLight = YaruColors.titleBarLight;

/// The title bar colour of a dark style preview window.
const kAppearancePreviewTitleBarDark = YaruColors.titleBarDark;

/// The border colour around an unselected light style preview.
final kAppearancePreviewBorderLight =
    YaruColors.porcelain.scale(lightness: -0.165);

/// The border colour around an unselected dark style preview.
const kAppearancePreviewBorderDark = YaruColors.inkstone;

/// The description colour in the dark theme.
final kAppearanceDescriptionDark =
    YaruColors.porcelain.scale(lightness: -0.104);

/// The maximum width of the style previews.
const kAppearancePreviewMaxWidth = 640.0;

/// The gap between the style previews.
const kAppearancePreviewGap = 24.0;

/// The radius of the style previews.
const kAppearancePreviewRadius = 10.0;

/// The drawing width of the style previews.
const kAppearancePreviewDesignWidth = 160.0;

/// The drawing height of the style previews.
const kAppearancePreviewDesignHeight = 100.0;

/// The aspect ratio of the style previews.
const kAppearancePreviewAspectRatio =
    kAppearancePreviewDesignWidth / kAppearancePreviewDesignHeight;

/// The gap between the appearance title and description.
const kAppearanceTitleDescriptionSpacing = 6.0;

/// The gap between the main sections of the appearance page.
const kAppearanceSectionSpacing = 24.0;

/// The gap between a style preview and its label.
const kAppearanceStyleLabelSpacing = 12.0;

/// The gap between a style preview and its selection border.
const kAppearanceStyleSelectionGap = 3.0;

/// The width of a selected style preview border.
const kAppearanceStyleSelectionWidth = 2.0;

/// The gap between the selection ring and the focus ring around a style preview.
const kAppearanceStyleFocusGap = 1.0;

/// The distance from a style preview's edge to the inner edge of its focus ring.
const kAppearanceStyleFocusOffset = kAppearanceStyleSelectionGap +
    kAppearanceStyleSelectionWidth +
    kAppearanceStyleFocusGap;

/// The width of the focus ring around a style preview.
const kAppearanceStyleFocusWidth = 2.0;

/// The stroke alignment that draws the style preview focus ring at
/// [kAppearanceStyleFocusOffset].
const kAppearanceStyleFocusStrokeAlign =
    1 + 2 * kAppearanceStyleFocusOffset / kAppearanceStyleFocusWidth;

/// The duration of the selection animations on the appearance page.
const kAppearanceSelectionAnimationDuration = Duration(milliseconds: 150);

/// The size of an accent colour swatch.
const kAppearanceAccentSwatchSize = 32.0;

/// The visual gap between accent colour disks.
const kAppearanceAccentSwatchGap = 12.0;

/// The layout gap between accent swatches, excluding their selection rings.
const kAppearanceAccentSwatchLayoutGap = kAppearanceAccentSwatchGap -
    2 *
        (kAppearanceAccentSwatchSelectionGap +
            kAppearanceAccentSwatchSelectionWidth);

/// The width of the selected accent colour swatch ring.
const kAppearanceAccentSwatchSelectionWidth = 2.0;

/// The gap between an accent colour swatch and its selection ring.
const kAppearanceAccentSwatchSelectionGap = 2.0;

/// The size of the check mark inside an accent colour swatch.
const kAppearanceAccentSwatchIconSize = 16.0;
