import 'dart:async';

/// Supported push notification categories in Callora.
enum NotificationTopic {
  emergencyAlerts(
    'Emergency Alerts',
    'Urgent safety, weather, and utility alerts.',
  ),
  announcements(
    'Announcements',
    'Community updates, maintenance, and events.',
  ),
  groupMessages(
    'Group Messages',
    'Messages from neighbourhood, family, and volunteer groups.',
  ),
  invitations(
    'Invitations',
    'Community invite codes and membership requests.',
  ),
  accountActivity(
    'Account Activity',
    'Sign-ins, password resets, and role changes.',
  );

  const NotificationTopic(this.label, this.description);

  final String label;
  final String description;
}

/// Structured push notification payload.
class PushNotificationPayload {
  const PushNotificationPayload({
    required this.id,
    required this.topic,
    required this.title,
    required this.body,
    required this.receivedAt,
    this.isRead = false,
  });

  final String id;
  final NotificationTopic topic;
  final String title;
  final String body;
  final DateTime receivedAt;
  final bool isRead;
}

/// Abstract push notification service for Callora.
abstract interface class NotificationService {
  bool isTopicEnabled(NotificationTopic topic);
  void setTopicEnabled(NotificationTopic topic, {required bool enabled});
  Future<bool> deliver(PushNotificationPayload payload);
  Stream<PushNotificationPayload> get onNotification;
  List<PushNotificationPayload> get history;
}

/// Local in-memory implementation of [NotificationService] used prior to
/// backend/FCM provider wiring.
class LocalNotificationService implements NotificationService {
  LocalNotificationService({Set<NotificationTopic>? initiallyEnabled})
      : _enabledTopics =
            initiallyEnabled ?? Set<NotificationTopic>.of(NotificationTopic.values);

  final Set<NotificationTopic> _enabledTopics;
  final List<PushNotificationPayload> _history = [];
  final StreamController<PushNotificationPayload> _controller =
      StreamController<PushNotificationPayload>.broadcast();

  @override
  bool isTopicEnabled(NotificationTopic topic) => _enabledTopics.contains(topic);

  @override
  void setTopicEnabled(NotificationTopic topic, {required bool enabled}) {
    if (enabled) {
      _enabledTopics.add(topic);
    } else {
      _enabledTopics.remove(topic);
    }
  }

  @override
  Future<bool> deliver(PushNotificationPayload payload) async {
    if (!isTopicEnabled(payload.topic)) return false;
    _history.insert(0, payload);
    _controller.add(payload);
    return true;
  }

  @override
  Stream<PushNotificationPayload> get onNotification => _controller.stream;

  @override
  List<PushNotificationPayload> get history => List.unmodifiable(_history);

  void dispose() {
    _controller.close();
  }
}
