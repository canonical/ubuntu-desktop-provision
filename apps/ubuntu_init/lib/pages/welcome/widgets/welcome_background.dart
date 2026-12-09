import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:yaru/yaru.dart';

/// The dark, full-window background used by the welcome page.
class WelcomeBackground extends StatelessWidget {
  const WelcomeBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    if (colorScheme.isHighContrast) {
      return ColoredBox(color: colorScheme.surface, child: child);
    }

    return ColoredBox(
      color: YaruColors.jet,
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  YaruColors.porcelain.withValues(alpha: 0),
                  YaruColors.porcelain.withValues(alpha: 0.05),
                ],
                stops: const [0.06, 1],
              ),
            ),
          ),
          Positioned(
            top: -6,
            left: 0,
            right: 0,
            height: 1000,
            child: OverflowBox(
              minWidth: 1720,
              maxWidth: 1720,
              child: ImageFiltered(
                imageFilter: ui.ImageFilter.blur(sigmaX: 130, sigmaY: 130),
                child: const CustomPaint(painter: _WelcomeGlowPainter()),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _WelcomeGlowPainter extends CustomPainter {
  const _WelcomeGlowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = ui.Gradient.radial(
        Offset.zero,
        1,
        [
          YaruColors.orange.withValues(alpha: 0.34),
          YaruColors.red.withValues(alpha: 0.20),
          YaruColors.magenta.withValues(alpha: 0.10),
          YaruColors.magenta.withValues(alpha: 0),
        ],
        const [0, 0.32, 0.55, 0.75],
      );
    canvas
      ..save()
      ..translate(size.width * 0.5, size.height * 0.45)
      ..scale(size.width * 0.45, size.height * 0.40)
      ..drawCircle(Offset.zero, 1, paint)
      ..restore();
  }

  @override
  bool shouldRepaint(covariant _WelcomeGlowPainter oldDelegate) => false;
}
