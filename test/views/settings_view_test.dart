import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/views/settings/settings_view.dart';

import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

void main() {
  Future<void> pumpSettings(
    WidgetTester tester,
    Size size, {
    House? house,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      wrapForTest(
        ChangeNotifierProvider<PrefsService>.value(
          value: PrefsService.instance,
          child: SettingsView(house: house),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('a wide window opens the first section beside the sections', (
    tester,
  ) async {
    await pumpSettings(tester, const Size(1400, 900));

    expect(find.text(m.settings.generalSection), findsOneWidget);
    expect(find.text(m.settings.interfaceSection), findsOneWidget);
    // General is on show without anything being picked first.
    expect(find.text(m.settings.language), findsOneWidget);
  });

  testWidgets('picking a section swaps what is beside them', (tester) async {
    await pumpSettings(tester, const Size(1400, 900));

    await tester.tap(find.text(m.settings.interfaceSection));
    await tester.pumpAndSettle();

    expect(find.text(m.settings.interfaceNavigationPage), findsOneWidget);
    expect(find.text(m.settings.language), findsNothing);
  });

  testWidgets('a narrow window keeps the sections a list of screens', (
    tester,
  ) async {
    await pumpSettings(tester, const Size(400, 800));

    expect(find.text(m.settings.generalSection), findsOneWidget);
    // Nothing is open beside the list; a section is a screen you go to.
    expect(find.text(m.settings.language), findsNothing);
  });

  group('house', () {
    testWidgets('appears only with a house on screen', (tester) async {
      await pumpSettings(tester, const Size(400, 800));
      expect(find.text(m.settings.houseSection), findsNothing);

      await pumpSettings(tester, const Size(400, 800), house: makeHouse());
      expect(find.text(m.settings.houseSection), findsOneWidget);
    });

    testWidgets('lists the house-wide setup for that house', (tester) async {
      await pumpSettings(
        tester,
        const Size(400, 800),
        house: makeHouse(name: 'Beach house'),
      );

      await tester.tap(find.text(m.settings.houseSection));
      await tester.pumpAndSettle();

      expect(find.text(m.settings.houseBody('Beach house')), findsOneWidget);
      expect(
        find.text(m.settings.houseCategories, findRichText: true),
        findsOneWidget,
      );
    });
  });

  group('search', () {
    Finder richText(String text) => find.text(text, findRichText: true);

    Future<void> search(WidgetTester tester, String text) async {
      await tester.enterText(find.byType(TextField), text);
      await tester.pumpAndSettle();
    }

    String listsHeading(String section) =>
        '${m.settings.interfaceSection} → ${m.settings.interfaceListsSection}'
        ' · $section';

    testWidgets('finds a setting by its name, under where it lives', (
      tester,
    ) async {
      await pumpSettings(tester, const Size(400, 800));

      await search(tester, 'density');

      expect(richText(m.settings.density), findsOneWidget);
      expect(
        find.text(listsHeading(m.settings.interfaceDisplaySection)),
        findsOneWidget,
      );
      expect(richText(m.settings.checkboxPosition), findsNothing);
      expect(find.text(m.settings.generalSection), findsNothing);
    });

    testWidgets('finds a setting by one of its options', (tester) async {
      await pumpSettings(tester, const Size(400, 800));

      await search(tester, m.settings.densityNames.compact);

      expect(richText(m.settings.density), findsOneWidget);
    });

    testWidgets('a result can be changed where it is found', (tester) async {
      await pumpSettings(tester, const Size(400, 800));
      await search(tester, 'density');

      await tester.tap(richText(m.settings.density));
      await tester.pumpAndSettle();
      await tester.tap(find.text(m.settings.densityNames.compact));
      await tester.pumpAndSettle();

      expect(PrefsService.instance.checklistDensity, 'compact');
      unawaited(PrefsService.instance.setChecklistDensity('normal'));
    });

    testWidgets('says so when nothing matches', (tester) async {
      await pumpSettings(tester, const Size(400, 800));

      await search(tester, 'zzqx');

      expect(find.text(m.settings.searchEmpty), findsOneWidget);
    });

    testWidgets('a setting this server leaves out is never found', (
      tester,
    ) async {
      await pumpSettings(tester, const Size(400, 800));

      await search(tester, m.settings.keepScreenOnWhileShopping);

      expect(find.text(m.settings.searchEmpty), findsOneWidget);
    });

    testWidgets('on a wide window the heading opens the page and ends the '
        'search', (tester) async {
      await pumpSettings(tester, const Size(1400, 900));
      await search(tester, 'language');

      expect(richText(m.settings.language), findsOneWidget);

      await tester.tap(find.text(m.settings.generalSection).last);
      await tester.pumpAndSettle();

      expect(find.text('language'), findsNothing);
      expect(richText(m.settings.language), findsOneWidget);
      expect(find.text(m.settings.theme, findRichText: true), findsOneWidget);
    });
  });
}
