import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ubuntu_bootstrap/l10n.dart';
import 'package:ubuntu_bootstrap/pages/storage/guided_resize/storage_size_dialog.dart';
import 'package:ubuntu_utils/ubuntu_utils.dart';
import 'package:ubuntu_widgets/ubuntu_widgets.dart';

void main() {
  testWidgets('keyboard can open the unit menu without closing the dialog',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: GlobalUbuntuBootstrapLocalizations.delegates,
      home: const Scaffold(),
    ));
    final result = showStorageSizeDialog(
      tester.element(find.byType(Scaffold)),
      title: 'Resize',
      name: 'Test',
      initialSize: toBytes(100, DataUnit.megabytes),
      minimumSize: toBytes(50, DataUnit.megabytes),
      maximumSize: toBytes(200, DataUnit.megabytes),
    );
    await tester.pumpAndSettle();
    var reachedMenu = false;
    for (var i = 0; i < 12; i++) {
      final focusContext = FocusManager.instance.primaryFocus?.context;
      if (focusContext
              ?.findAncestorWidgetOfExactType<MenuButtonBuilder<DataUnit>>() !=
          null) {
        reachedMenu = true;
        break;
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
    }
    expect(reachedMenu, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(StorageSizeDialog), findsOneWidget);
    expect(find.byType(MenuItemButton), findsWidgets);
    final initialFocus = FocusManager.instance.primaryFocus;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus, isNot(same(initialFocus)));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(StorageSizeDialog), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(await result, isNull);
  });
}
