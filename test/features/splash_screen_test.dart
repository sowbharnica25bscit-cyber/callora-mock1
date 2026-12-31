import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/app/router/app_router.dart';
import 'package:callora/core/services/session_service.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/splash/splash_screen.dart';

void main() {
  Widget buildTestApp(SessionStatus status) {
    return MaterialApp(
      theme: CalloraTheme.light,
      onGenerateRoute: AppRouter.onGenerateRoute,
      home: SplashScreen(
        sessionResolver: DefaultSessionResolver(initialStatus: status),
        splashDelay: const Duration(milliseconds: 50),
      ),
    );
  }

  testWidgets('SplashScreen routes unauthenticated users to Sign In', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestApp(SessionStatus.unauthenticated));
    expect(find.text('Callora'), findsOneWidget);
    expect(find.text('Preparing your community...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('SplashScreen routes users needing onboarding to Onboarding', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestApp(SessionStatus.needsOnboarding));

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Callora'), findsOneWidget);
  });

  testWidgets('SplashScreen routes authenticated users to Home dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestApp(SessionStatus.authenticated));

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.text('Dashboard Overview'), findsOneWidget);
  });
}
