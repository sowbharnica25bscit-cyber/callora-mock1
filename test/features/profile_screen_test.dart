import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/profile/member_profile_data.dart';
import 'package:callora/features/profile/profile_screen.dart';

void main() {
  testWidgets('Edits member profile fields, privacy settings, and saves', (
    tester,
  ) async {
    EditableMemberProfile? saved;
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: Scaffold(
          body: ProfileScreen(onSave: (p) => saved = p),
        ),
      ),
    );

    expect(find.text('Member Profile'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Karthik Nair');
    await tester.enterText(
      find.byType(TextFormField).at(4),
      'Penicillin allergy',
    );

    final locationSwitch = find.widgetWithText(
      SwitchListTile,
      'Allow location sharing during alerts',
    );
    await tester.ensureVisible(locationSwitch);
    await tester.tap(locationSwitch);
    await tester.pump();

    await tester.ensureVisible(find.text('Save Profile'));
    await tester.tap(find.text('Save Profile'));
    await tester.pump();

    expect(saved?.fullName, 'Karthik Nair');
    expect(saved?.medicalNotes, 'Penicillin allergy');
    expect(saved?.allowLocationDuringAlerts, isTrue);
  });

  testWidgets('Validates empty full name before saving', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const Scaffold(body: ProfileScreen()),
      ),
    );

    await tester.enterText(find.byType(TextFormField).at(0), '');
    await tester.ensureVisible(find.text('Save Profile'));
    await tester.tap(find.text('Save Profile'));
    await tester.pump();

    expect(find.text('Enter your full name'), findsOneWidget);
  });
}
