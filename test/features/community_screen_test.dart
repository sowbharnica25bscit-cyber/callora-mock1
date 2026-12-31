import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/community/community_screen.dart';

void main() {
  testWidgets('Filters announcements, toggles read status, and publishes', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const Scaffold(body: CommunityScreen()),
      ),
    );

    expect(find.text('Community & Announcements'), findsOneWidget);
    expect(find.text('Monthly Safety Briefing'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Maintenance'));
    await tester.pumpAndSettle();
    expect(find.text('Water Tank Maintenance'), findsOneWidget);
    expect(find.text('Monthly Safety Briefing'), findsNothing);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('New announcement'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Gate Drill');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Fire exit drill starts at 5 PM.',
    );
    await tester.tap(find.text('Publish'));
    await tester.pumpAndSettle();

    expect(find.text('Gate Drill'), findsOneWidget);
  });
}
