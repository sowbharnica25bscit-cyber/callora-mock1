import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/models/core_models.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/community/community_onboarding_screen.dart';

void main() {
  testWidgets('Joins community using invite code and invitation link', (
    tester,
  ) async {
    Community? selected;
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: CommunityOnboardingScreen(
          onCommunityReady: (c) => selected = c,
        ),
      ),
    );

    await tester.enterText(
      find.byType(TextField),
      'https://callora.app/join/OAK-4821',
    );
    await tester.tap(find.text('Join Community'));
    await tester.pump();

    expect(selected?.name, 'Oakridge Residents');
  });

  testWidgets('Searches and joins a community', (tester) async {
    Community? selected;
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: CommunityOnboardingScreen(
          onCommunityReady: (c) => selected = c,
        ),
      ),
    );

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Maple');
    await tester.pump();
    expect(find.text('Maple Park Watch'), findsOneWidget);
    expect(find.text('Oakridge Residents'), findsNothing);

    await tester.tap(find.text('Join'));
    await tester.pump();
    expect(selected?.name, 'Maple Park Watch');
  });

  testWidgets('Creates a new community with generated join code', (
    tester,
  ) async {
    Community? created;
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: CommunityOnboardingScreen(
          onCommunityReady: (c) => created = c,
        ),
      ),
    );

    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'Riverside Neighbors',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'West Riverside');
    await tester.tap(find.text('Create Community'));
    await tester.pump();

    expect(created?.name, 'Riverside Neighbors');
    expect(created?.area, 'West Riverside');
    expect(created?.joinCode, isNotNull);
  });
}
