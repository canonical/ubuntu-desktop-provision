import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'package:subiquity_client/subiquity_client.dart';
import 'package:subiquity_test/subiquity_test.dart';
import 'package:ubuntu_bootstrap/l10n.dart';
import 'package:ubuntu_bootstrap/pages/storage/manual/storage_columns.dart';
import 'package:ubuntu_bootstrap/pages/storage/manual/storage_table.dart';

void main() {
  final sda = fakeDisk(path: '/dev/sda', size: 11);
  final sdb = fakeDisk(
    path: '/dev/sdb',
    size: 22,
    partitions: [
      const Partition(
        number: 1,
        size: 2211,
        os: OsProber(long: 'Ubuntu 18.04', label: '', type: ''),
      ),
      const Gap(offset: 2211, size: 2222, usable: GapUsable.YES),
    ],
  );
  final sdc = fakeDisk(
    path: '/dev/sdc',
    size: 33,
    partitions: [
      const Partition(number: 1, size: 3311),
      const Partition(number: 2, size: 3322),
      const Gap(offset: 3322, size: 3333, usable: GapUsable.YES),
    ],
  );
  final sdd = fakeDisk(
    path: '/dev/sdd',
    size: 44,
    partitions: [
      const Partition(number: 1, size: 4411),
      const Partition(number: 2, size: 4422),
      const Partition(number: 3, size: 4433),
      const Gap(offset: 4433, size: 4444, usable: GapUsable.YES),
    ],
  );

  final pathColumn = StorageColumn(
    titleBuilder: (_) => const Text('path'),
    diskBuilder: (_, disk) => Text(disk.path!),
    gapBuilder: (_, disk, gap) => const SizedBox.shrink(),
    partitionBuilder: (_, disk, partition) {
      return Text('${disk.path}${partition.number}');
    },
  );

  final sizeColumn = StorageColumn(
    titleBuilder: (_) => const Text('size'),
    diskBuilder: (_, disk) => Text('${disk.size}b'),
    gapBuilder: (_, disk, gap) => Text('${gap.size}b'),
    partitionBuilder: (_, disk, partition) => Text('${partition.size}b'),
  );

  Widget buildTable(
    List<StorageColumn> columns, {
    AutoScrollController? controller,
    CanSelectStorage? canSelect,
    IsStorageSelected? isSelected,
    OnStorageSelected? onSelected,
  }) {
    return MaterialApp(
      localizationsDelegates: GlobalUbuntuBootstrapLocalizations.delegates,
      home: StorageTable(
        columns: columns,
        storages: [sda, sdb, sdc, sdd],
        controller: controller,
        canSelect: canSelect,
        isSelected: isSelected,
        onSelected: onSelected,
      ),
    );
  }

  testWidgets('columns', (tester) async {
    await tester.pumpWidget(buildTable([pathColumn, sizeColumn]));

    expect(find.text('path'), findsOneWidget);
    // sda
    expect(find.text('/dev/sda'), findsOneWidget);
    // sdb
    expect(find.text('/dev/sdb'), findsOneWidget);
    expect(find.text('/dev/sdb1'), findsOneWidget);
    // sdc
    expect(find.text('/dev/sdc'), findsOneWidget);
    expect(find.text('/dev/sdc1'), findsOneWidget);
    expect(find.text('/dev/sdc2'), findsOneWidget);
    // sdd
    expect(find.text('/dev/sdd'), findsOneWidget);
    expect(find.text('/dev/sdd1'), findsOneWidget);
    expect(find.text('/dev/sdd2'), findsOneWidget);
    expect(find.text('/dev/sdd3'), findsOneWidget);

    expect(find.text('size'), findsOneWidget);
    // sda
    expect(find.text('11b'), findsOneWidget);
    // sdb
    expect(find.text('22b'), findsOneWidget);
    expect(find.text('2211b'), findsOneWidget);
    expect(find.text('2222b'), findsOneWidget);
    // sdc
    expect(find.text('33b'), findsOneWidget);
    expect(find.text('3311b'), findsOneWidget);
    expect(find.text('3322b'), findsOneWidget);
    expect(find.text('3333b'), findsOneWidget);
    // sdd
    expect(find.text('44b'), findsOneWidget);
    expect(find.text('4411b'), findsOneWidget);
    expect(find.text('4422b'), findsOneWidget);
    expect(find.text('4433b'), findsOneWidget);
    expect(find.text('4444b'), findsOneWidget);
  });

  testWidgets('disk selection', (tester) async {
    int? selectedDisk;

    await tester.pumpWidget(
      buildTable(
        [pathColumn, sizeColumn],
        canSelect: (disk, [partition = -1]) => disk == 1, // sdb
        isSelected: (disk, [partition = -1]) => disk == 2, // sdc
        onSelected: (disk, [partition = -1]) => selectedDisk = disk,
      ),
    );

    // cannot select
    await tester.tap(find.text('/dev/sda'));
    await tester.pump();
    expect(selectedDisk, isNull);

    // can select
    await tester.tap(find.text('/dev/sdb'));
    await tester.pump();
    expect(selectedDisk, equals(1));

    selectedDisk = null;

    // cannot unselect
    await tester.tap(find.text('/dev/sdc'));
    await tester.pump();
    expect(selectedDisk, isNull);

    // cannot select
    await tester.tap(find.text('/dev/sdd'));
    await tester.pump();
    expect(selectedDisk, isNull);
  });

  testWidgets('manual disk rows distinguish equal-sized drive models',
      (tester) async {
    int? selectedDisk;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: GlobalUbuntuBootstrapLocalizations.delegates,
        home: StorageTable(
          columns: [StorageDeviceColumn(), sizeColumn],
          storages: [
            fakeDisk(path: '/dev/sda', size: 1000).copyWith(
              vendor: '  Samsung ',
              model: ' 970 PRO  ',
              partitions: [
                const Partition(number: 1, size: 500, path: '/dev/sda1'),
              ],
            ),
            fakeDisk(path: '/dev/sdb', size: 1000).copyWith(
              vendor: 'Samsung',
              model: '980 PRO',
            ),
            fakeDisk(path: '/dev/sdc', size: 1000).copyWith(
              vendor: '',
              model: '  ',
            ),
            fakeDisk(
              path: '/dev/sdd',
              size: 1000,
              vendor: '  Western Digital ',
            ),
            fakeDisk(path: '/dev/sde', size: 1000, model: ' DC500M  '),
          ],
          canSelect: (disk, [partition = -1]) => true,
          onSelected: (disk, [partition = -1]) => selectedDisk = disk,
        ),
      ),
    );

    expect(find.text('sda - Samsung 970 PRO'), findsOneWidget);
    expect(find.text('sdb - Samsung 980 PRO'), findsOneWidget);
    expect(find.text('sdc'), findsOneWidget);
    expect(find.text('sdd - Western Digital'), findsOneWidget);
    expect(find.text('sde - DC500M'), findsOneWidget);
    expect(find.text('sda1'), findsOneWidget);

    await tester.tap(find.text('sdb - Samsung 980 PRO'));
    expect(selectedDisk, 1);
  });

  testWidgets('partition selection', (tester) async {
    int? selectedDisk;
    int? selectedPartition;

    await tester.pumpWidget(
      buildTable(
        [pathColumn, sizeColumn],
        canSelect: (disk, [partition = -1]) =>
            disk == 1 || partition == 1, // sdb1, sdc2, sdd2
        isSelected: (disk, [partition = -1]) => partition == 2, // sdd3
        onSelected: (disk, [partition = -1]) {
          selectedDisk = disk;
          selectedPartition = partition;
        },
      ),
    );

    // can select
    await tester.ensureVisible(find.text('/dev/sdb1'));
    await tester.pump();
    await tester.tap(find.text('/dev/sdb1'));
    await tester.pump();
    expect(selectedDisk, equals(1));
    expect(selectedPartition, isZero);

    selectedDisk = null;
    selectedPartition = null;

    // cannot select
    await tester.ensureVisible(find.text('/dev/sdc1'));
    await tester.pump();
    await tester.tap(find.text('/dev/sdc1'));
    await tester.pump();
    expect(selectedDisk, isNull);
    expect(selectedPartition, isNull);

    // can select
    await tester.ensureVisible(find.text('/dev/sdc2'));
    await tester.pump();
    await tester.tap(find.text('/dev/sdc2'));
    await tester.pump();
    expect(selectedDisk, equals(2));
    expect(selectedPartition, equals(1));

    selectedDisk = null;
    selectedPartition = null;

    // cannot unselect
    await tester.ensureVisible(find.text('/dev/sdd3'));
    await tester.pump();
    await tester.tap(find.text('/dev/sdd3'));
    await tester.pump();
    expect(selectedDisk, isNull);
    expect(selectedPartition, isNull);
  });

  testWidgets('existing os', (tester) async {
    await tester.pumpWidget(buildTable([StorageSystemColumn()]));

    expect(find.text('Ubuntu 18.04'), findsOneWidget);
  });

  testWidgets('keeps column headings in place while scrolling rows',
      (tester) async {
    tester.view.physicalSize = const Size(800, 240);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final controller = AutoScrollController();
    addTearDown(controller.dispose);
    (int, int)? selected;
    await tester.pumpWidget(
      buildTable(
        [pathColumn, sizeColumn],
        controller: controller,
        canSelect: (_, [__ = -1]) => true,
        onSelected: (disk, [partition = -1]) => selected = (disk, partition),
      ),
    );
    await tester.pumpAndSettle();

    final heading = find.text('path').last;
    final row = find.text('/dev/sdb1');
    final headingOrigin = tester.getTopLeft(heading);
    final rowOrigin = tester.getTopLeft(row);

    controller.jumpTo(96);
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(heading), headingOrigin);
    expect(tester.getTopLeft(row).dy, closeTo(rowOrigin.dy - 96, 0.1));
    final semantics = tester.ensureSemantics();
    try {
      await tester.pump();
      final accessibleTables = find.semantics.byPredicate(
        (node) => node.role == SemanticsRole.table,
      );
      expect(accessibleTables.evaluate(), hasLength(1));
    } finally {
      semantics.dispose();
    }

    await tester.tapAt(tester.getCenter(heading));
    expect(selected, isNull);
    await tester.tap(row);
    expect(selected, (1, 0));

    await tester.sendEventToBinding(
      PointerScrollEvent(
        position: tester.getCenter(heading),
        scrollDelta: const Offset(0, 48),
      ),
    );
    await tester.pumpAndSettle();
    expect(controller.offset, greaterThan(96));
  });

  testWidgets('can scroll a partition into view below the pinned headings',
      (tester) async {
    tester.view.physicalSize = const Size(800, 240);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final controller = AutoScrollController(
      viewportBoundaryGetter: () =>
          const Rect.fromLTRB(0, kMinInteractiveDimension, 0, 0),
    );
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildTable([pathColumn, sizeColumn], controller: controller),
    );
    await tester.pumpAndSettle();

    final animation = controller.scrollToIndex(
      Object.hashAll([2, 1]),
      preferPosition: AutoScrollPosition.begin,
    );
    await tester.pumpAndSettle();
    await animation;

    expect(controller.offset, greaterThan(0));
    final headingBottom = tester.getBottomLeft(find.text('path').last).dy;
    expect(
      tester.getTopLeft(find.text('/dev/sdc2')).dy,
      greaterThan(headingBottom),
    );
  });

  testWidgets('scrolls horizontally when wider than the viewport',
      (tester) async {
    tester.view.physicalSize = const Size(300, 240);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final wideColumn = StorageColumn(
      titleBuilder: (_) => const Text('wide'),
      diskBuilder: (_, __) => const SizedBox(width: 1000),
      gapBuilder: (_, __, ___) => const SizedBox(width: 1000),
      partitionBuilder: (_, __, ___) => const SizedBox(width: 1000),
    );

    final controller = AutoScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      buildTable([pathColumn, wideColumn, sizeColumn], controller: controller),
    );
    await tester.pumpAndSettle();
    controller.jumpTo(96);
    await tester.pumpAndSettle();

    final heading = find.text('size').last;
    final cell = find.text('11b');
    final headingOrigin = tester.getTopLeft(heading);
    expect(headingOrigin.dx, closeTo(tester.getTopLeft(cell).dx, 0.1));

    final horizontal = find.byWidgetPredicate(
      (w) => w is SingleChildScrollView && w.scrollDirection == Axis.horizontal,
    );
    expect(horizontal, findsOneWidget);

    final position = tester
        .state<ScrollableState>(
          find
              .descendant(of: horizontal, matching: find.byType(Scrollable))
              .first,
        )
        .position;
    expect(position.maxScrollExtent, greaterThan(0));

    await tester.drag(horizontal, const Offset(-200, 0));
    await tester.pump();
    expect(position.pixels, greaterThan(0));
    expect(
      tester.getTopLeft(heading),
      headingOrigin.translate(-position.pixels, 0),
    );
    expect(
      tester.getTopLeft(heading).dx,
      closeTo(tester.getTopLeft(cell).dx, 0.1),
    );
  });
}
