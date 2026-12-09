import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/appearance/appearance_constants.dart';
import 'package:yaru/yaru.dart';

/// A temporary placeholder for a style preview.
class AppearancePreviewPlaceholder extends StatelessWidget {
  const AppearancePreviewPlaceholder({
    required this.brightness,
    super.key,
  });

  final Brightness brightness;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AspectRatio(
      aspectRatio: kAppearancePreviewAspectRatio,
      child: ColoredBox(
        color: brightness == Brightness.dark
            ? colorScheme.surfaceContainerHighest
            : colorScheme.surfaceContainerLow,
        child: Center(
          child: Icon(
            YaruIcons.desktop,
            size: kYaruIconSize * 2,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
