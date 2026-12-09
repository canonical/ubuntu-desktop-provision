import 'package:flutter/material.dart';
import 'package:yaru/yaru.dart';

class WelcomeLink extends StatelessWidget {
  const WelcomeLink({
    required this.label,
    required this.onPressed,
    this.focusNode,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final showFocusBorder = YaruTheme.maybeOf(context)?.focusBorders ?? false;
    final button = TextButton(
      onPressed: onPressed,
      focusNode: focusNode,
      style: TextButton.styleFrom(
        foregroundColor: theme.colorScheme.onSurface,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: theme.textTheme.bodyMedium!.copyWith(
          decoration: TextDecoration.underline,
        ),
      ),
      child: Text(label),
    );
    return showFocusBorder
        ? YaruFocusBorder.primary(
            borderRadius: BorderRadius.circular(kYaruButtonRadius),
            child: button,
          )
        : button;
  }
}
