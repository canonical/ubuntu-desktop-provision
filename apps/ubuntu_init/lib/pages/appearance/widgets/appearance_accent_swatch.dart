import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:ubuntu_init/pages/appearance/appearance_constants.dart';
import 'package:yaru/yaru.dart';

/// A selectable accent colour swatch.
class AppearanceAccentSwatch extends StatelessWidget {
  const AppearanceAccentSwatch({
    required this.accent,
    required this.label,
    required this.selected,
    required this.onPressed,
    super.key,
  });

  final AppearanceAccent accent;
  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final outerSize = kAppearanceAccentSwatchSize +
        2 *
            (kAppearanceAccentSwatchSelectionGap +
                kAppearanceAccentSwatchSelectionWidth);
    final checkColor =
        ThemeData.estimateBrightnessForColor(accent.color) == Brightness.dark
            ? YaruColors.porcelain
            : YaruColors.jet;

    final swatch = Container(
      width: kAppearanceAccentSwatchSize,
      height: kAppearanceAccentSwatchSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: accent.color,
      ),
      child: selected
          ? Icon(
              YaruIcons.checkmark,
              size: kAppearanceAccentSwatchIconSize,
              color: checkColor,
            )
          : null,
    );

    final content = InkWell(
      onTap: onPressed,
      excludeFromSemantics: true,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      customBorder: const CircleBorder(),
      child: SizedBox(
        width: outerSize,
        height: outerSize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (selected)
              Container(
                width: outerSize,
                height: outerSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.colorScheme.surface,
                  border: Border.all(
                    color: accent.color,
                    width: kAppearanceAccentSwatchSelectionWidth,
                  ),
                ),
              ),
            swatch,
          ],
        ),
      ),
    );

    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Semantics(
        container: true,
        button: true,
        checked: selected,
        inMutuallyExclusiveGroup: true,
        label: label,
        onTap: onPressed,
        child: YaruFocusBorder.primary(
          borderRadius: BorderRadius.circular(outerSize / 2),
          borderStrokeAlign: BorderSide.strokeAlignOutside,
          child: content,
        ),
      ),
    );
  }
}
