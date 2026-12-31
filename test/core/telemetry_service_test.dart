import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/services/telemetry_service.dart';
import 'package:callora/core/theme/app_theme.dart';
import 'package:callora/core/widgets/state_views.dart';

void main() {
  test('LocalTelemetryService respects opt-in and strips PII keys', () {
    final telemetry = LocalTelemetryService();
    telemetry.logEvent('alert_viewed', properties: {'severity': 'critical'});
    expect(telemetry.eventLog, isEmpty);

    telemetry.analyticsEnabled = true;
    telemetry.logEvent(
      'profile_updated',
      properties: {
        'role': 'coordinator',
        'email': 'secret@example.com',
        'phone': '+91 99999 00000',
      },
    );

    expect(telemetry.eventLog, hasLength(1));
    expect(telemetry.eventLog.first.properties, {'role': 'coordinator'});

    telemetry.recordError(
      StateError('Offline sync failed'),
      context: 'sync_worker',
      isFatal: false,
    );
    expect(telemetry.errorLog, hasLength(1));
    expect(telemetry.errorLog.first.context, 'sync_worker');
  });

  testWidgets('CalloraErrorView renders message and invokes retry', (
    tester,
  ) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: Scaffold(
          body: CalloraErrorView(
            message: 'Unable to reach community server',
            onRetry: () => retried = true,
          ),
        ),
      ),
    );

    expect(find.text('Unable to reach community server'), findsOneWidget);
    await tester.tap(find.text('Try Again'));
    expect(retried, isTrue);
  });

  testWidgets('CalloraLoadingView and CalloraEmptyView render cleanly', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: CalloraTheme.light,
        home: const Scaffold(
          body: Column(
            children: [
              CalloraLoadingView(message: 'Syncing alerts...'),
              CalloraEmptyView(
                title: 'No alerts',
                message: 'Your community is clear.',
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Syncing alerts...'), findsOneWidget);
    expect(find.text('No alerts'), findsOneWidget);
  });
}
