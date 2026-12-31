import 'package:material_ui/material_ui.dart';

import '../../core/services/notification_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';

/// Application settings and push notification preferences screen.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, this.notificationService});

  final NotificationService? notificationService;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final NotificationService _service;
  bool _ownsService = false;

  @override
  void initState() {
    super.initState();
    if (widget.notificationService != null) {
      _service = widget.notificationService!;
    } else {
      _service = LocalNotificationService();
      _ownsService = true;
    }
  }

  @override
  void dispose() {
    if (_ownsService && _service is LocalNotificationService) {
      _service.dispose();
    }
    super.dispose();
  }

  Future<void> _sendTestNotification() async {
    final delivered = await _service.deliver(
      PushNotificationPayload(
        id: 'notif-${DateTime.now().millisecondsSinceEpoch}',
        topic: NotificationTopic.emergencyAlerts,
        title: 'Callora Test Alert',
        body: 'Push notifications are active on this device.',
        receivedAt: DateTime.now(),
      ),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            delivered
                ? 'Test notification delivered'
                : 'Emergency Alerts notifications are muted',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CalloraCard(
              child: Row(
                children: [
                  const Icon(AppIcons.settings, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('App Settings', style: textTheme.titleLarge),
                        Text(
                          'Manage push notifications and preferences',
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            CalloraCard(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    child: Text(
                      'Push Notifications',
                      style: textTheme.titleMedium,
                    ),
                  ),
                  ...NotificationTopic.values.map(
                    (topic) => SwitchListTile(
                      title: Text(topic.label),
                      subtitle: Text(topic.description),
                      value: _service.isTopicEnabled(topic),
                      onChanged: (enabled) => setState(
                        () => _service.setTopicEnabled(topic, enabled: enabled),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            CalloraPrimaryButton(
              label: 'Send Test Notification',
              icon: AppIcons.alerts,
              onPressed: _sendTestNotification,
            ),
          ],
        ),
      ),
    );
  }
}
