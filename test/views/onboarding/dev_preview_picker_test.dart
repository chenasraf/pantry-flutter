import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/checklists/checklists_dev_dialogs.dart';
import 'package:pantry/views/onboarding/app_tour.dart';

void main() {
  test('the search tour comes with updates from before 0.41.0', () {
    expect(Tour.upgradeToursAfter('0.40.0'), [Tour.search]);
    expect(Tour.upgradeToursAfter('0.41.0'), isEmpty);
  });

  testWidgets('the preview picker sums up each platform', (tester) async {
    ChecklistsDevLastSeenChoice? picked;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => picked = await showDialog(
              context: context,
              builder: (_) => const ChecklistsDevLastSeenPickerDialog(),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final dev = m.onboarding.dev;
    final latest = '${dev.previewNoPages} · ${dev.previewTours(1)}';
    await tester.tap(find.text(dev.platformDesktop));
    await tester.pumpAndSettle();
    expect(find.text(latest), findsOneWidget);

    await tester.tap(find.text(dev.platformAndroid));
    await tester.pumpAndSettle();
    expect(find.text(latest), findsNothing);
    expect(
      find.text('${dev.previewPages(2)} · ${dev.previewTours(1)}'),
      findsOneWidget,
    );

    await tester.tap(find.text('0.41.0'));
    await tester.pumpAndSettle();
    expect(picked?.value, '0.41.0');
    expect(picked?.platform, DevOnboardingPlatform.android);
  });
}
