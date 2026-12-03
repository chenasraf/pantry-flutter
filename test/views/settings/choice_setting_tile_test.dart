import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pantry/views/settings/settings_tiles.dart';

import '../../helpers/test_app.dart';

void main() {
  Future<List<String>> pumpTile(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final picked = <String>[];
    var value = 'normal';
    await tester.pumpWidget(
      wrapForTest(
        StatefulBuilder(
          builder: (context, setState) => SettingsList(
            children: [
              SettingsGroup(
                children: [
                  ChoiceSettingTile<String>(
                    icon: Icons.density_medium,
                    title: 'Density',
                    subtitle: 'How much room each row takes.',
                    value: value,
                    options: const ['normal', 'compact'],
                    labelOf: (v) => v == 'normal' ? 'Normal' : 'Compact',
                    descriptionOf: (v) =>
                        v == 'compact' ? 'The most rows on screen.' : null,
                    onChanged: (v) {
                      picked.add(v!);
                      setState(() => value = v);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    return picked;
  }

  testWidgets('the current pick shows on the row before it is opened', (
    tester,
  ) async {
    await pumpTile(tester, const Size(400, 800));

    expect(find.text('How much room each row takes.'), findsOneWidget);
    expect(find.text('Normal'), findsOneWidget);
    expect(find.text('Compact'), findsNothing);
  });

  testWidgets('a narrow window lists the options on a screen of their own', (
    tester,
  ) async {
    final picked = await pumpTile(tester, const Size(400, 800));

    await tester.tap(find.text('Density'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Density'), findsOneWidget);
    expect(find.text('The most rows on screen.'), findsOneWidget);

    await tester.tap(find.text('Compact'));
    await tester.pumpAndSettle();

    expect(picked, ['compact']);
    expect(find.byType(AppBar), findsNothing);
    expect(find.text('Compact'), findsOneWidget);
  });

  testWidgets('a wide window lists the options in a popover by the row', (
    tester,
  ) async {
    final picked = await pumpTile(tester, const Size(1200, 800));

    await tester.tap(find.text('Density'));
    await tester.pumpAndSettle();

    expect(find.byType(PopupMenuItem<int>), findsNWidgets(2));
    expect(find.text('The most rows on screen.'), findsOneWidget);

    await tester.tap(find.text('Compact'));
    await tester.pumpAndSettle();

    expect(picked, ['compact']);
    expect(find.byType(PopupMenuItem<int>), findsNothing);
  });

  testWidgets('picking the current option again changes nothing', (
    tester,
  ) async {
    final picked = await pumpTile(tester, const Size(400, 800));

    await tester.tap(find.text('Density'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Normal').last);
    await tester.pumpAndSettle();

    expect(picked, isEmpty);
  });
}
