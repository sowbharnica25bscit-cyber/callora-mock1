import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/dashboard/dashboard_screen.dart';

void main() {
  testWidgets('Dashboard renders all core sections and handles quick actions', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const Scaffold(body: DashboardScreen()),
      ),
    );

    expect(find.text('Dashboard Overview'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Recent Alerts'), findsOneWidget);
    expect(find.text('Community Announcements'), findsOneWidget);
    expect(find.text('Emergency Contacts'), findsOneWidget);
    expect(find.text('Member Status'), findsOneWidget);

    await tester.tap(find.text('Send Alert'));
    await tester.pump();
    expect(find.text('Alert composer opened'), findsOneWidget);
  });
}
