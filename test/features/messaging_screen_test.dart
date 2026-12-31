import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/messaging/messaging_screen.dart';

void main() {
  testWidgets('Sends a message and flags a message for moderation', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const MessagingScreen(),
      ),
    );

    expect(find.text('Community Messaging'), findsOneWidget);
    expect(find.text('Gate B lighting has been repaired.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Checking North Park now');
    await tester.tap(find.byTooltip('Send message'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(find.text('Checking North Park now'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, 300));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Flag message').first);
    await tester.pump();
    expect(find.text('Flagged'), findsOneWidget);
  });
}
