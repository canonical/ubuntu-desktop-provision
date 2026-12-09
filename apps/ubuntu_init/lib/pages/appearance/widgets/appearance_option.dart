import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/appearance/appearance_constants.dart';
import 'package:ubuntu_wizard/ubuntu_wizard.dart';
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
    final borderRadius = BorderRadius.circular(kYaruButtonRadius);

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: width,
          child: Theme(
            data: theme.copyWith(
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
            ),
            child: YaruSelectableContainer(
              selected: selected,
              padding: const EdgeInsets.all(kAppearanceStyleSelectionWidth),
              selectionColor: accentColor,
              borderRadius: BorderRadius.circular(
                kYaruButtonRadius + kAppearanceStyleSelectionWidth,
              ),
              onTap: onPressed,
              child: Container(
                padding: const EdgeInsets.all(kAppearanceStyleSelectionGap),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: borderRadius,
                  border: Border.all(
                    color: selected
                        ? Colors.transparent
                        : theme.colorScheme.outlineVariant,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: borderRadius,
                  child: preview,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: kWizardSpacing / 2),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: kAppearanceSelectionAnimationDuration,
              width: kAppearanceStyleIndicatorSize,
              height: kAppearanceStyleIndicatorSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected
                      ? accentColor
                      : theme.colorScheme.onSurfaceVariant,
                  width: selected ? kAppearanceStyleIndicatorWidth : 2,
                ),
              ),
            ),
            const SizedBox(width: kWizardSpacing / 2),
            Text(label, style: theme.textTheme.bodyMedium),
          ],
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
      child: ExcludeSemantics(child: content),
    );
  }
}
