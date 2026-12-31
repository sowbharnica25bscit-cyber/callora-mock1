import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';
import '../../core/constants/app_constants.dart';

/// Initial splash screen placeholder wired into navigation architecture.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shield_outlined, size: 64),
            const SizedBox(height: 16),
            const Text(
              AppConstants.appName,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            const Text(AppConstants.appTagline),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () =>
                  Navigator.of(context).pushReplacementNamed(AppRoutes.auth),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
