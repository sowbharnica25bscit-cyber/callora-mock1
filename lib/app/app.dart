import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import 'router/app_router.dart';
import 'router/app_routes.dart';

/// Root widget for the Callora application.
class CalloraApp extends StatelessWidget {
  const CalloraApp({super.key, this.initialRoute = AppRoutes.splash});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
      ),
      initialRoute: initialRoute,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
