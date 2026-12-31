import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/contacts/contacts_screen.dart';

void main() {
  testWidgets('Filters contacts by category and triggers call/SMS actions', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const Scaffold(body: ContactsScreen()),
      ),
    );

    expect(find.text('Emergency Contacts'), findsOneWidget);
    expect(find.text('National Emergency'), findsOneWidget);

    await tester.tap(find.text('Medical'));
    await tester.pumpAndSettle();
    expect(find.text('City Ambulance'), findsOneWidget);
    expect(find.text('National Emergency'), findsNothing);

    await tester.tap(find.byTooltip('Call City Ambulance'));
    await tester.pump();
    expect(find.text('Calling City Ambulance (108)'), findsOneWidget);
  });

  testWidgets('Adds a new offline-cached emergency contact', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const Scaffold(body: ContactsScreen()),
      ),
    );

    await tester.tap(find.byTooltip('Add contact'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Dr. Rao Clinic');
    await tester.enterText(find.byType(TextFormField).at(1), '+91 90000 11111');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Dr. Rao Clinic'), findsOneWidget);
  });
}
