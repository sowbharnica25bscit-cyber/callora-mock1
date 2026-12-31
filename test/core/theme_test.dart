import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/theme/app_colors.dart';
import 'package:callora/core/theme/app_spacing.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/core/widgets/callora_components.dart';

void main() {
  test('Light and dark themes configure distinct brightness and brand colors',
      () {
    expect(CalloraTheme.light.brightness, Brightness.light);
    expect(CalloraTheme.dark.brightness, Brightness.dark);
    expect(CalloraTheme.light.colorScheme.primary, AppColors.primary);
    expect(CalloraTheme.dark.colorScheme.primary, AppColors.primaryLight);
    expect(CalloraTheme.light.colorScheme.error, AppColors.emergency);
  });

  testWidgets('CalloraPrimaryButton meets minimum 48dp touch target', (
    tester,
  ) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: Scaffold(
          body: CalloraPrimaryButton(
            label: 'Send Alert',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    final size = tester.getSize(find.byType(FilledButton));
    expect(size.height, greaterThanOrEqualTo(AppSpacing.minTouchTarget));

    await tester.tap(find.text('Send Alert'));
    expect(tapped, isTrue);
  });

  testWidgets('CalloraCard and CalloraTextField render cleanly in dark mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.dark,
        home: const Scaffold(
          body: CalloraCard(
            child: CalloraTextField(
              label: 'Emergency Contact',
              hintText: 'Enter phone number',
            ),
          ),
        ),
      ),
    );

    expect(find.text('Emergency Contact'), findsOneWidget);
  });
}
