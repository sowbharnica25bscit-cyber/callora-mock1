import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/app/app.dart';
import 'package:callora/app/router/app_routes.dart';
import 'package:callora/core/models/core_models.dart';
import 'package:callora/core/services/offline_cache_service.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/community/community_onboarding_screen.dart';
import 'package:callora/features/messaging/messaging_screen.dart';

void main() {
  testWidgets(
    'End-to-end flow: Splash -> Auth -> Onboarding -> Dashboard -> Tabs',
    (tester) async {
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

      // Community announcements tab
      await tester.tap(find.text('Community'));
      await tester.pumpAndSettle();
      expect(find.text('Community & Announcements'), findsOneWidget);

      // Emergency contacts tab
      await tester.tap(find.text('Contacts'));
      await tester.pumpAndSettle();
      expect(find.text('Emergency Contacts'), findsOneWidget);

      // Emergency alerts tab & confirmation
      await tester.tap(find.text('Alerts'));
      await tester.pumpAndSettle();
      expect(find.text('Community Alerts'), findsOneWidget);
      await tester.tap(find.text('Confirm Safe').first);
      await tester.pump();
      expect(find.text('29/42 confirmed'), findsOneWidget);
    },
  );

  testWidgets('Integration: community join and offline snapshot persistence', (
    tester,
  ) async {
    Community? joined;
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: CommunityOnboardingScreen(
          onCommunityReady: (c) => joined = c,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'OAK-4821');
    await tester.tap(find.text('Join Community'));
    await tester.pump();
    expect(joined?.name, 'Oakridge Residents');

    final cache = LocalOfflineCacheService();
    await cache.saveSnapshot(
      OfflineCacheSnapshot(
        communityName: joined!.name,
        communitySummary: '${joined!.memberCount} members',
        emergencyContacts: const ['112 National Emergency'],
        recentAnnouncements: const ['Monthly Safety Briefing'],
        incidentInstructions: const ['Meet at North Park Gate'],
        cachedAt: DateTime(2026, 12, 31, 12, 0),
      ),
    );
    final restored = await cache.loadSnapshot();
    expect(restored?.communityName, 'Oakridge Residents');
    expect(restored?.emergencyContacts, contains('112 National Emergency'));
  });

  testWidgets('Integration: messaging send flow works inside app routes', (
    tester,
  ) async {
    await tester.pumpWidget(
      const CalloraApp(initialRoute: AppRoutes.messaging),
    );
    expect(find.byType(MessagingScreen), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'All clear at Gate B');
    await tester.tap(find.byTooltip('Send message'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(find.text('All clear at Gate B'), findsOneWidget);
  });
}
