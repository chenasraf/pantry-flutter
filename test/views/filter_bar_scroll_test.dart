import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/views/checklists/checklists_body_controller.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';
import 'package:pantry_core/sync/sync_manager.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const secureStorage = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  late ChecklistsBodyController body;

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, (call) async {
          return call.method == 'readAll' ? <String, String>{} : null;
        });
    SyncManager.instance.setOnline(false);
    InputKindService.instance.debugForced = InputKind.touch;
    body = ChecklistsBodyController(
      domain: ChecklistsController(houseId: 1),
      scrollController: null,
      appBarSpecHolder: null,
    );
  });

  tearDown(() {
    InputKindService.instance.debugForced = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, null);
  });

  /// Feeds the bar a scroll to [pixels] that moved by [delta], in a list that
  /// scrolls as far as [max].
  Future<void> scroll(
    WidgetTester tester, {
    required double pixels,
    required double delta,
    double max = 2000,
  }) async {
    await tester.pumpWidget(const SizedBox());
    body.onListScroll(
      ScrollUpdateNotification(
        metrics: FixedScrollMetrics(
          minScrollExtent: 0,
          maxScrollExtent: max,
          pixels: pixels,
          viewportDimension: 600,
          axisDirection: AxisDirection.down,
          devicePixelRatio: 1,
        ),
        context: tester.element(find.byType(SizedBox)),
        scrollDelta: delta,
      ),
    );
  }

  testWidgets('scrolling down hides the bar and scrolling up brings it back', (
    tester,
  ) async {
    await scroll(tester, pixels: 300, delta: 20);
    expect(body.filterBarShown, isFalse);

    await scroll(tester, pixels: 280, delta: -20);
    expect(body.filterBarShown, isTrue);
  });

  testWidgets('bouncing back from past the end leaves the bar hidden', (
    tester,
  ) async {
    await scroll(tester, pixels: 1990, delta: 20);
    expect(body.filterBarShown, isFalse);

    await scroll(tester, pixels: 2040, delta: 50);
    await scroll(tester, pixels: 2010, delta: -30);
    await scroll(tester, pixels: 2000, delta: -10);
    expect(body.filterBarShown, isFalse);
  });

  testWidgets('a list barely longer than the screen keeps the bar', (
    tester,
  ) async {
    await scroll(tester, pixels: 40, delta: 20, max: 100);
    expect(body.filterBarShown, isTrue);
  });

  testWidgets('with a pointer the bar stays on screen', (tester) async {
    InputKindService.instance.debugForced = InputKind.pointer;

    await scroll(tester, pixels: 300, delta: 20);
    expect(body.filterBarShown || body.filterBarPinned, isTrue);
  });
}
