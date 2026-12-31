import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/map/community_map_screen.dart';

void main() {
  testWidgets('Filters map points and displays selected location details', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const CommunityMapScreen(),
      ),
    );

    expect(find.text('Community Map'), findsOneWidget);
    expect(find.text('North Park Gate'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Block C Gas Leak (Incident)'));
    await tester.pump();
    expect(find.text('Block C Gas Leak'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Shelter'));
    await tester.pumpAndSettle();
    expect(
      find.bySemanticsLabel('Community Hall Shelter (Shelter)'),
      findsOneWidget,
    );
  });
}
