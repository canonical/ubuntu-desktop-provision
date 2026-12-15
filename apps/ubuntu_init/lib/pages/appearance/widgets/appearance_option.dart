import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/appearance/appearance_constants.dart';
import 'package:yaru/yaru.dart';

/// A selectable style preview with a label.
class AppearanceOption extends StatelessWidget {
  const AppearanceOption({
    required this.width,
    required this.label,
    required this.preview,
    required this.selected,
    required this.accentColor,
    required this.onPressed,
    super.key,
  });

  final double width;
  final String label;
  final Widget preview;
  final bool selected;
  final Color accentColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(kAppearancePreviewRadius);
    final borderColor = theme.brightness == Brightness.dark
        ? kAppearancePreviewBorderDark
        : kAppearancePreviewBorderLight;
    final ringExtent =
        kAppearanceStyleSelectionGap + kAppearanceStyleSelectionWidth;

    final previewTile = Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: borderRadius,
          child: preview,
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedContainer(
              duration: kAppearanceSelectionAnimationDuration,
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                border: Border.all(
                  color: selected ? Colors.transparent : borderColor,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: -ringExtent,
          top: -ringExtent,
          right: -ringExtent,
          bottom: -ringExtent,
          child: IgnorePointer(
            child: AnimatedContainer(
              duration: kAppearanceSelectionAnimationDuration,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  kAppearancePreviewRadius + ringExtent,
                ),
                border: Border.all(
                  color: selected ? accentColor : Colors.transparent,
                  width: kAppearanceStyleSelectionWidth,
                ),
              ),
            ),
          ),
        ),
      ],
    );

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: width,
          child: YaruFocusBorder.primary(
            borderRadius: BorderRadius.circular(kAppearancePreviewRadius),
            borderWidth: kAppearanceStyleFocusWidth,
            borderStrokeAlign: kAppearanceStyleFocusStrokeAlign,
            child: InkWell(
              onTap: onPressed,
              excludeFromSemantics: true,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              customBorder: RoundedRectangleBorder(borderRadius: borderRadius),
              child: previewTile,
            ),
          ),
        ),
        const SizedBox(height: kAppearanceStyleLabelSpacing),
        ExcludeSemantics(
          child: Text(label, style: theme.textTheme.bodyMedium),
        ),
      ],
    );

    return Semantics(
      container: true,
      button: true,
      checked: selected,
      inMutuallyExclusiveGroup: true,
      label: label,
      onTap: onPressed,
      child: content,
    );
  }
}
