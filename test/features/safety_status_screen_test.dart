import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/safety/safety_status_screen.dart';

void main() {
  testWidgets('Updates member live safety status with note', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const SafetyStatusScreen(),
      ),
    );

    expect(find.text('Live Safety Status'), findsOneWidget);
    expect(find.text('Current status: Safe'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField),
      'Waiting near north gate',
    );
    await tester.tap(find.widgetWithText(OutlinedButton, 'Need Assistance'));
    await tester.pump();

    expect(find.text('Current status: Need Assistance'), findsOneWidget);
    expect(find.text('Waiting near north gate'), findsOneWidget);
  });
}
