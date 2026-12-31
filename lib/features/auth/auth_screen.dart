import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';

/// Authentication screen entry point for Callora.
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 48),
            const SizedBox(height: 12),
            const Text('Sign in to your Callora community'),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => Navigator.of(context)
                  .pushReplacementNamed(AppRoutes.onboarding),
              child: const Text('Continue to Onboarding'),
            ),
          ],
        ),
      ),
    );
  }
}
