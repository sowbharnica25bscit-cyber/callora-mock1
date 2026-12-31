import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/models/user_role.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/groups/contact_groups_screen.dart';

void main() {
  testWidgets('Admin can filter and create contact groups', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const ContactGroupsScreen(currentRole: UserRole.admin),
      ),
    );

    expect(find.text('Oakridge East Block'), findsOneWidget);

    await tester.tap(find.text('Volunteer'));
    await tester.pumpAndSettle();
    expect(find.text('First Aid Volunteers'), findsOneWidget);
    expect(find.text('Oakridge East Block'), findsNothing);

    await tester.tap(find.byTooltip('Create group'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Block C Response');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text('Block C Response'), findsOneWidget);
  });

  testWidgets('Regular member sees read-only notice and no create action', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const ContactGroupsScreen(currentRole: UserRole.member),
      ),
    );

    expect(find.byTooltip('Create group'), findsNothing);
    expect(
      find.text('Only admins and coordinators can create or edit groups.'),
      findsOneWidget,
    );
  });
}
