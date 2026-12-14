import 'package:flutter/material.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:ubuntu_init/pages/appearance/appearance_constants.dart';
import 'package:yaru/yaru.dart';

/// A live preview of the desktop in the selected style and accent colour.
class AppearancePreview extends StatelessWidget {
  const AppearancePreview({
    required this.accent,
    required this.brightness,
    super.key,
  });

  final AppearanceAccent accent;
  final Brightness brightness;

  @override
  Widget build(BuildContext context) {
    final highContrast = Theme.of(context).colorScheme.isHighContrast;
    return YaruTheme(
      data: YaruThemeData(
        variant: _previewVariant(accent),
        themeMode:
            brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
        highContrast: highContrast,
      ),
      child: Builder(
        builder: (context) {
          final theme = Theme.of(context);
          return AspectRatio(
            aspectRatio: kAppearancePreviewAspectRatio,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(kAppearancePreviewRadius),
              child: SizedBox.expand(
                child: CustomPaint(
                  key: const ValueKey('appearance-preview-paint'),
                  painter: _AppearancePreviewPainter(
                    colorScheme: theme.colorScheme,
                    brightness: theme.brightness,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

YaruVariant _previewVariant(AppearanceAccent accent) {
  return switch (accent) {
    AppearanceAccent.green => YaruVariant.olive,
    AppearanceAccent.teal => YaruVariant.prussianGreen,
    AppearanceAccent.slate => YaruVariant.sage,
    _ => accent.variant,
  };
}

class _AppearancePreviewPainter extends CustomPainter {
  const _AppearancePreviewPainter({
    required this.colorScheme,
    required this.brightness,
  });

  static const _windowRadius = 3.0;
  static const _titleBarHeight = 9.0;
  static const _backWindow = Rect.fromLTWH(60, 14, 76, 52);
  static const _frontWindow = Rect.fromLTWH(24, 36, 76, 52);
  static const _shadowOffset = Offset(0, 1);
  static const _shadowBlur = 1.6;
  static const _shadowAlpha = 0.35;
  static const _accentButtonOffset = Offset(56, 43);
  static const _accentButtonSize = Size(16, 5);
  static const _accentButtonRadius = 2.5;

  static const _wallpaperStops = [0.0, 0.6, 1.0];
  static const _lightWallpaperStartLightness = -0.4;
  static const _lightWallpaperStartSaturation = 0.28;
  static const _darkWallpaperStartLightness = -0.86;
  static const _lightWallpaperMiddleLightness = -0.13;
  static const _lightWallpaperMiddleLerp = 0.4;
  static const _darkWallpaperRedLightness = -0.9;
  static const _darkWallpaperMiddleLerp = 0.35;
  static const _darkWallpaperEndJetLightness = -0.13;
  static const _darkWallpaperEndLerp = 0.3;

  final ColorScheme colorScheme;
  final Brightness brightness;

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / kAppearancePreviewDesignWidth;
    final scaleY = size.height / kAppearancePreviewDesignHeight;
    canvas.save();
    canvas.scale(scaleX, scaleY);

    final dark = brightness == Brightness.dark;
    const previewRect = Rect.fromLTWH(
      0,
      0,
      kAppearancePreviewDesignWidth,
      kAppearancePreviewDesignHeight,
    );
    final wallpaper = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      stops: _wallpaperStops,
      colors: [
        _wallpaperStart(dark),
        _wallpaperMiddle(dark),
        _wallpaperEnd(dark),
      ],
    );
    canvas.drawRect(
      previewRect,
      Paint()..shader = wallpaper.createShader(previewRect),
    );

    _drawWindow(
      canvas,
      _backWindow,
      body: kAppearancePreviewWindowDark,
      titleBar: kAppearancePreviewTitleBarDark,
    );
    _drawWindow(
      canvas,
      _frontWindow,
      body: dark ? kAppearancePreviewWindowDark : kAppearancePreviewWindowLight,
      titleBar: dark
          ? kAppearancePreviewTitleBarDark
          : kAppearancePreviewTitleBarLight,
      accent: colorScheme.primary,
    );

    canvas.restore();
  }

  void _drawWindow(
    Canvas canvas,
    Rect rect, {
    required Color body,
    required Color titleBar,
    Color? accent,
  }) {
    final window = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(_windowRadius),
    );
    canvas.drawRRect(
      window.shift(_shadowOffset),
      Paint()
        ..color = YaruColors.jet.withValues(alpha: _shadowAlpha)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, _shadowBlur),
    );
    canvas.drawRRect(window, Paint()..color = body);

    final titleBarRect = Rect.fromLTWH(
      rect.left,
      rect.top,
      rect.width,
      _titleBarHeight,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        titleBarRect,
        topLeft: const Radius.circular(_windowRadius),
        topRight: const Radius.circular(_windowRadius),
      ),
      Paint()..color = titleBar,
    );

    if (accent != null) {
      _drawRRect(
        canvas,
        Rect.fromLTWH(
          rect.left + _accentButtonOffset.dx,
          rect.top + _accentButtonOffset.dy,
          _accentButtonSize.width,
          _accentButtonSize.height,
        ),
        _accentButtonRadius,
        accent,
      );
    }
  }

  Color _wallpaperStart(bool dark) {
    return dark
        ? YaruColors.magenta.scale(lightness: _darkWallpaperStartLightness)
        : YaruColors.magenta.scale(
            lightness: _lightWallpaperStartLightness,
            saturation: _lightWallpaperStartSaturation,
          );
  }

  Color _wallpaperMiddle(bool dark) {
    return dark
        ? Color.lerp(
            YaruColors.magenta.scale(lightness: _darkWallpaperStartLightness),
            YaruColors.red.scale(lightness: _darkWallpaperRedLightness),
            _darkWallpaperMiddleLerp,
          )!
        : Color.lerp(
            YaruColors.red.scale(lightness: _lightWallpaperMiddleLightness),
            YaruColors.magenta.scale(lightness: _lightWallpaperMiddleLightness),
            _lightWallpaperMiddleLerp,
          )!;
  }

  Color _wallpaperEnd(bool dark) {
    return dark
        ? Color.lerp(
            YaruColors.jet.scale(lightness: _darkWallpaperEndJetLightness),
            YaruColors.red.scale(lightness: _darkWallpaperRedLightness),
            _darkWallpaperEndLerp,
          )!
        : YaruColors.orange;
  }

  void _drawRRect(
    Canvas canvas,
    Rect rect,
    double radius,
    Color color,
  ) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _AppearancePreviewPainter oldDelegate) {
    return oldDelegate.colorScheme != colorScheme ||
        oldDelegate.brightness != brightness;
  }
}
