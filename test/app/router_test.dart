import 'package:flutter_test/flutter_test.dart';

import 'package:callora/app/app.dart';
import 'package:callora/app/router/app_routes.dart';

void main() {
  testWidgets('Navigates from Splash to Auth, Onboarding, and Home shell', (
    tester,
  ) async {
    await tester.pumpWidget(const CalloraApp());
    expect(find.text('Callora'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();
    expect(find.text('Sign In'), findsOneWidget);

    await tester.ensureVisible(find.text('Continue with Google'));
    await tester.tap(find.text('Continue with Google'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Callora'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Dashboard Overview'), findsOneWidget);
  });

  testWidgets('HomeShell switches tabs and opens Settings', (tester) async {
    await tester.pumpWidget(const CalloraApp(initialRoute: AppRoutes.home));

    expect(find.text('Dashboard Overview'), findsOneWidget);

    await tester.tap(find.text('Community'));
    await tester.pumpAndSettle();
    expect(find.text('Community & Announcements'), findsOneWidget);

    await tester.tap(find.text('Contacts'));
    await tester.pumpAndSettle();
    expect(find.text('Emergency Contacts'), findsOneWidget);

    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();
    expect(find.text('Community Alerts'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Member Profile'), findsOneWidget);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('App Settings'), findsOneWidget);
  });
}
