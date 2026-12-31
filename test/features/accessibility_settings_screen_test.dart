import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/l10n/app_localizations.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/settings/accessibility_settings_screen.dart';

void main() {
  testWidgets('Switches to Arabic RTL layout and updates localized preview', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const AccessibilitySettingsScreen(),
      ),
    );

    expect(find.text('Layout direction: LTR (Left-to-Right)'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<AppLanguage>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية (Arabic)').last);
    await tester.pumpAndSettle();

    expect(find.text('Layout direction: RTL (Right-to-Left)'), findsOneWidget);
    expect(find.text('أنا بأمان'), findsOneWidget);
  });
}
