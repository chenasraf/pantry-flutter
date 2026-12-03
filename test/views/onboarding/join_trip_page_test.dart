import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/onboarding/pages/join_trip_page.dart';

void main() {
  testWidgets('renders the pitch, the banner mock and what joining costs', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: JoinTripOnboardingPage())),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text(m.onboarding.joinTripTitle), findsOneWidget);
    expect(find.text(m.onboarding.joinTripBody), findsOneWidget);
    expect(find.text(m.onboarding.joinTripHow), findsOneWidget);

    // The mock says what the real banner says, down to the wording, so the
    // banner is recognised rather than read when it turns up.
    expect(
      find.text(
        m.shopping.bannerHousemateShoppingAt(
          m.onboarding.joinTripMockHousemate,
          m.onboarding.shoppingMockStoreActive,
        ),
      ),
      findsOneWidget,
    );
    expect(find.widgetWithText(FilledButton, m.shopping.join), findsOneWidget);
  });
}
