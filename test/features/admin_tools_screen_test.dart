import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/models/user_role.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/admin/admin_tools_screen.dart';

void main() {
  testWidgets('Admin approves invitation, warns member, and resolves report', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const AdminToolsScreen(currentRole: UserRole.admin),
      ),
    );

    await tester.tap(find.text('Approve'));
    await tester.pump();
    expect(find.text('No pending invitations.'), findsOneWidget);
    expect(find.text('Karthik Nair'), findsOneWidget);

    await tester.ensureVisible(find.text('Warn').first);
    await tester.tap(find.text('Warn').first);
    await tester.pump();
    expect(find.text('Member • Warnings: 1'), findsOneWidget);

    await tester.ensureVisible(find.text('Resolve'));
    await tester.tap(find.text('Resolve'));
    await tester.pump();
    expect(find.text('Resolved'), findsOneWidget);
  });

  testWidgets('Blocks access for regular members', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const AdminToolsScreen(currentRole: UserRole.member),
      ),
    );

    expect(
      find.text('Access restricted to community admins and moderators.'),
      findsOneWidget,
    );
  });
}
