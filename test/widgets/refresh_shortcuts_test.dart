import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/widgets/refresh_shortcuts.dart';

void main() {
  Future<void> pressCmdR(WidgetTester tester) async {
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyR);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
  }

  testWidgets('Cmd+R, Ctrl+R and F5 refresh the screen', (tester) async {
    var refreshes = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: RefreshShortcuts(
          onRefresh: () => refreshes++,
          child: const Scaffold(),
        ),
      ),
    );

    await pressCmdR(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyR);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.f5);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyR);

    expect(refreshes, 3);
  });

  testWidgets('a screen under another one is left alone', (tester) async {
    var below = 0;
    var above = 0;
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        home: RefreshShortcuts(
          onRefresh: () => below++,
          child: const Scaffold(),
        ),
      ),
    );
    navigator.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) =>
            RefreshShortcuts(onRefresh: () => above++, child: const Scaffold()),
      ),
    );
    await tester.pumpAndSettle();

    await pressCmdR(tester);

    expect(above, 1);
    expect(below, 0);
  });

  testWidgets('a field keeps the focus it asks for', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: RefreshShortcuts(
          onRefresh: () {},
          child: const Scaffold(body: TextField(autofocus: true)),
        ),
      ),
    );
    await tester.pump();

    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.focusNode.hasFocus, isTrue);
  });
}
