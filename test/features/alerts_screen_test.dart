import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/alerts/alerts_screen.dart';

void main() {
  testWidgets('Confirms safety and broadcasts a new emergency alert', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const Scaffold(body: AlertsScreen()),
      ),
    );

    expect(find.text('Community Alerts'), findsOneWidget);
    expect(find.text('28/42 confirmed'), findsOneWidget);

    await tester.tap(find.text('Confirm Safe').first);
    await tester.pump();
    expect(find.text('29/42 confirmed'), findsOneWidget);

    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Road Blocked');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Tree down near east exit.',
    );
    await tester.enterText(find.byType(TextFormField).at(2), 'East Gate');
    await tester.enterText(
      find.byType(TextFormField).at(3),
      'Use the north exit instead.',
    );
    await tester.tap(find.text('Broadcast'));
    await tester.pumpAndSettle();

    expect(find.text('Road Blocked'), findsOneWidget);
  });
}
