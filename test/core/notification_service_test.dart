import 'package:flutter_test/flutter_test.dart';

import 'package:callora/core/services/notification_service.dart';

void main() {
  test('LocalNotificationService delivers enabled topics and blocks muted ones',
      () async {
    final service = LocalNotificationService();
    final received = <PushNotificationPayload>[];
    final sub = service.onNotification.listen(received.add);

    final alertPayload = PushNotificationPayload(
      id: 'n-1',
      topic: NotificationTopic.emergencyAlerts,
      title: 'Storm Warning',
      body: 'Heavy rain expected.',
      receivedAt: DateTime(2026, 12, 31, 12, 0),
    );

    expect(await service.deliver(alertPayload), isTrue);
    expect(service.history.length, 1);

    service.setTopicEnabled(NotificationTopic.announcements, enabled: false);
    final announcementPayload = PushNotificationPayload(
      id: 'n-2',
      topic: NotificationTopic.announcements,
      title: 'Hall Meeting',
      body: 'Starts at 6 PM.',
      receivedAt: DateTime(2026, 12, 31, 12, 5),
    );

    expect(await service.deliver(announcementPayload), isFalse);
    expect(service.history.length, 1);

    await Future<void>.delayed(Duration.zero);
    expect(received.length, 1);

    await sub.cancel();
    service.dispose();
  });
}
