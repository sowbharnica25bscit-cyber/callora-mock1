import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/app/router/app_router.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/onboarding/onboarding_screen.dart';

void main() {
  testWidgets('Onboarding steps through all 3 slides and finishes', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        onGenerateRoute: AppRouter.onGenerateRoute,
        home: const OnboardingScreen(),
      ),
    );

    expect(find.text('Local Community Coordination'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Emergency Contacts Management'), findsOneWidget);
    expect(find.text('Back'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Alerts & Readiness'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Dashboard Overview'), findsOneWidget);
  });

  testWidgets('Skip button navigates directly to HomeShell', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        onGenerateRoute: AppRouter.onGenerateRoute,
        home: const OnboardingScreen(),
      ),
    );

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Dashboard Overview'), findsOneWidget);
  });
}
