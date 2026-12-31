import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/app/router/app_router.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/auth/auth_screen.dart';
import 'package:callora/features/auth/auth_service.dart';

void main() {
  Widget buildTestApp({AuthService authService = const MockAuthService()}) {
    return MaterialApp(
      theme: CalloraTheme.light,
      onGenerateRoute: AppRouter.onGenerateRoute,
      home: AuthScreen(authService: authService),
    );
  }

  testWidgets('Validates email and password before signing in', (tester) async {
    await tester.pumpWidget(buildTestApp());

    await tester.tap(find.text('Sign In with Email'));
    await tester.pump();
    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'member@callora.app',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'secret123');
    await tester.tap(find.text('Sign In with Email'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Callora'), findsOneWidget);
  });

  testWidgets('Validates phone sign-in flow', (tester) async {
    await tester.pumpWidget(buildTestApp());

    await tester.tap(find.text('Phone'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), '12345');
    await tester.tap(find.text('Continue with Phone'));
    await tester.pump();
    expect(find.text('Enter a valid 10+ digit phone number'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '+91 9876543210');
    await tester.tap(find.text('Continue with Phone'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Callora'), findsOneWidget);
  });

  testWidgets('Displays error message when authentication fails', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildTestApp(
        authService: const MockAuthService(
          forcedError: 'Invalid credentials',
        ),
      ),
    );

    await tester.ensureVisible(find.text('Continue with Google'));
    await tester.tap(find.text('Continue with Google'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(find.text('Invalid credentials'), findsOneWidget);
  });

  testWidgets('Opens password recovery dialog and sends reset link', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestApp());

    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(find.text('Reset Password'), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextFormField),
      ),
      'user@callora.app',
    );
    await tester.tap(find.text('Send Link'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(
      find.text('Password reset link sent to user@callora.app'),
      findsOneWidget,
    );
  });
}
