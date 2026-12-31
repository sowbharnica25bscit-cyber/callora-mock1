import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_theme.dart';
import 'router/app_router.dart';
import 'router/app_routes.dart';

/// Root widget for the Callora application.
class CalloraApp extends StatelessWidget {
  const CalloraApp({
    super.key,
    this.initialRoute = AppRoutes.splash,
    this.themeMode = ThemeMode.system,
  });

  final String initialRoute;
  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: CalloraTheme.light,
      darkTheme: CalloraTheme.dark,
      themeMode: themeMode,
      initialRoute: initialRoute,
      onGenerateInitialRoutes: (String routeName) => [
        AppRouter.onGenerateRoute(RouteSettings(name: routeName)),
      ],
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
