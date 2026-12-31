import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';

/// Onboarding screen introducing community setup and emergency readiness.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome to Callora')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.waving_hand_outlined, size: 48),
            const SizedBox(height: 12),
            const Text('Set up your local community & emergency contacts'),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () =>
                  Navigator.of(context).pushReplacementNamed(AppRoutes.home),
              child: const Text('Go to Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}
