import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ubuntu_init/pages/welcome/widgets/welcome_link.dart';
import 'package:yaru/yaru.dart';

void main() {
  testWidgets('shows a Yaru focus border', (tester) async {
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(
      YaruTheme(
        child: MaterialApp(
          theme: yaruLight,
          home: Scaffold(
            body: Center(
              child: WelcomeLink(
                label: 'Link',
                onPressed: () {},
                focusNode: focusNode,
              ),
            ),
          ),
        ),
      ),
    );

    focusNode.requestFocus();
    await tester.pumpAndSettle();

    final focusBorder = find.ancestor(
      of: find.byType(TextButton),
      matching: find.byType(YaruFocusBorder),
    );
    expect(focusBorder, findsOneWidget);

    final container = tester.widget<AnimatedContainer>(
      find
          .descendant(
            of: focusBorder,
            matching: find.byType(AnimatedContainer),
          )
          .first,
    );
    final decoration = container.foregroundDecoration! as BoxDecoration;
    final border = decoration.border! as Border;
    expect(border.top.color, isNot(Colors.transparent));
  });
}
