import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/privacy/privacy_settings_models.dart';
import 'package:callora/features/privacy/privacy_settings_screen.dart';

void main() {
  testWidgets('Updates privacy toggles and saves preferences', (tester) async {
    PrivacySettings? saved;
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: PrivacySettingsScreen(onSave: (s) => saved = s),
      ),
    );

    expect(find.text('Privacy & Permissions'), findsOneWidget);

    final analyticsSwitch = find.widgetWithText(
      SwitchListTile,
      'Share anonymous usage analytics',
    );
    await tester.ensureVisible(analyticsSwitch);
    await tester.tap(analyticsSwitch);
    await tester.pump();

    await tester.ensureVisible(find.text('Save Privacy Settings'));
    await tester.tap(find.text('Save Privacy Settings'));
    await tester.pump();

    expect(saved?.allowAnalytics, isTrue);
    expect(find.text('Privacy preferences saved'), findsOneWidget);
  });
}
