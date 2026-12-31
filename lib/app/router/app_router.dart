import 'package:material_ui/material_ui.dart';

import '../../features/admin/admin_tools_screen.dart';
import '../../features/alerts/alerts_screen.dart';
import '../../features/auth/auth_screen.dart';
import '../../features/community/community_onboarding_screen.dart';
import '../../features/community/community_screen.dart';
import '../../features/contacts/contacts_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/groups/contact_groups_screen.dart';
import '../../features/map/community_map_screen.dart';
import '../../features/messaging/messaging_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/privacy/privacy_settings_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/safety/safety_status_screen.dart';
import '../../features/settings/accessibility_settings_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../home_shell.dart';
import 'app_routes.dart';

/// Generates routes for all Callora destinations.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      AppRoutes.splash => const SplashScreen(),
      AppRoutes.auth => const AuthScreen(),
      AppRoutes.onboarding => const OnboardingScreen(),
      AppRoutes.communityOnboarding => const CommunityOnboardingScreen(),
      AppRoutes.home => const HomeShell(),
      AppRoutes.dashboard => const DashboardScreen(),
      AppRoutes.community => const CommunityScreen(),
      AppRoutes.contacts => const ContactsScreen(),
      AppRoutes.groups => const ContactGroupsScreen(),
      AppRoutes.alerts => const AlertsScreen(),
      AppRoutes.messaging => const MessagingScreen(),
      AppRoutes.map => const CommunityMapScreen(),
      AppRoutes.safetyStatus => const SafetyStatusScreen(),
      AppRoutes.adminTools => const AdminToolsScreen(),
      AppRoutes.profile => const ProfileScreen(),
      AppRoutes.settings => const SettingsScreen(),
      AppRoutes.privacy => const PrivacySettingsScreen(),
      AppRoutes.accessibility => const AccessibilitySettingsScreen(),
      _ => Scaffold(
          appBar: AppBar(title: const Text('Page Not Found')),
          body: Center(
            child: Text('No route defined for "${settings.name}"'),
          ),
        ),
    };

    return MaterialPageRoute<dynamic>(
      builder: (_) => page,
      settings: settings,
    );
  }
}
