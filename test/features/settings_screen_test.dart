import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/services/notification_service.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/features/settings/settings_screen.dart';

void main() {
  testWidgets('Settings toggles push topics and sends test notification', (
    tester,
  ) async {
    final service = LocalNotificationService();
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: SettingsScreen(notificationService: service),
      ),
    );

    expect(find.text('Push Notifications'), findsOneWidget);
    expect(find.text('Emergency Alerts'), findsOneWidget);
    expect(find.text('Account Activity'), findsOneWidget);

    await tester.ensureVisible(find.text('Send Test Notification'));
    await tester.tap(find.text('Send Test Notification'));
    await tester.pump();
    expect(find.text('Test notification delivered'), findsOneWidget);

    final emergencySwitch = find.widgetWithText(
      SwitchListTile,
      'Emergency Alerts',
    );
    await tester.ensureVisible(emergencySwitch);
    await tester.tap(emergencySwitch);
    await tester.pump();
    expect(service.isTopicEnabled(NotificationTopic.emergencyAlerts), isFalse);

    await tester.ensureVisible(find.text('Send Test Notification'));
    await tester.tap(find.text('Send Test Notification'));
    await tester.pump();
    expect(
      find.text('Emergency Alerts notifications are muted'),
      findsOneWidget,
    );

    service.dispose();
  });
}
