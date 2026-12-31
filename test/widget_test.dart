import 'package:flutter_test/flutter_test.dart';

import 'package:callora/app/app.dart';

void main() {
  testWidgets('CalloraApp renders app name and tagline on splash', (
    tester,
  ) async {
    await tester.pumpWidget(const CalloraApp());

    expect(find.text('Callora'), findsOneWidget);
    expect(
      find.text('Local community coordination & emergency contacts'),
      findsOneWidget,
    );

    // Flush the splash navigation timer cleanly before the test exits.
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();
  });
}
