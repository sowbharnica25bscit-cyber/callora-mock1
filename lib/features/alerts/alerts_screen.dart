import 'package:material_ui/material_ui.dart';

import '../../core/models/core_models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'alert_models.dart';

/// Emergency alert workflow screen for viewing, confirming, and sending urgent
/// community alerts with severity, location, instructions, and affected counts.
class AlertsScreen extends StatefulWidget {
  const AlertsScreen({
    super.key,
    this.initialAlerts = defaultEmergencyAlerts,
  });

  final List<EmergencyAlertItem> initialAlerts;

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  late List<EmergencyAlertItem> _alerts;

  @override
  void initState() {
    super.initState();
    _alerts = List.of(widget.initialAlerts);
  }

  Color _severityColor(AlertSeverity severity) => switch (severity) {
        AlertSeverity.critical => AppColors.emergency,
        AlertSeverity.warning => AppColors.warning,
        AlertSeverity.info => AppColors.info,
      };

  void _toggleConfirm(String id) {
    setState(() {
      _alerts =
          _alerts.map((a) => a.id == id ? a.toggleConfirm() : a).toList();
    });
  }

  Future<void> _showSendAlertDialog() async {
    final created = await showDialog<EmergencyAlertItem>(
      context: context,
      builder: (_) => const _SendAlertDialog(),
    );
    if (created == null || !mounted) return;
    setState(() => _alerts = [created, ..._alerts]);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Sent ${created.severity.label} alert to ${created.affectedMembers} members',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CalloraCard(
            child: Row(
              children: [
                const Icon(AppIcons.alerts, color: AppColors.emergency),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Community Alerts', style: textTheme.titleLarge),
                      Text(
                        '${_alerts.length} active alert notifications',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: _showSendAlertDialog,
                  icon: const Icon(Icons.campaign_outlined, size: 18),
                  label: const Text('Send'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ..._alerts.map(
            (alert) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: CalloraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          AppIcons.emergency,
                          color: _severityColor(alert.severity),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            alert.title,
                            style: textTheme.titleMedium,
                          ),
                        ),
                        Chip(
                          label: Text(alert.severity.label),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(alert.message, style: textTheme.bodyLarge),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        const Icon(AppIcons.location, size: 16),
                        const SizedBox(width: AppSpacing.xxs),
                        Expanded(
                          child: Text(
                            alert.location,
                            style: textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: _severityColor(alert.severity)
                            .withValues(alpha: 0.1),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusSm),
                      ),
                      child: Text(
                        'Instructions: ${alert.instructions}',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${alert.confirmationCount}/${alert.affectedMembers} confirmed',
                            style: textTheme.labelSmall,
                          ),
                        ),
                        alert.isConfirmedByMe
                            ? CalloraSecondaryButton(
                                label: 'Confirmed',
                                icon: Icons.check_circle_outline,
                                onPressed: () => _toggleConfirm(alert.id),
                              )
                            : CalloraPrimaryButton(
                                label: 'Confirm Safe',
                                onPressed: () => _toggleConfirm(alert.id),
                              ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SendAlertDialog extends StatefulWidget {
  const _SendAlertDialog();

  @override
  State<_SendAlertDialog> createState() => _SendAlertDialogState();
}

class _SendAlertDialogState extends State<_SendAlertDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  final _locationController = TextEditingController();
  final _instructionsController = TextEditingController();
  AlertSeverity _severity = AlertSeverity.critical;

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    _locationController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Send Emergency Alert'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Alert Title'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a title' : null,
              ),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _messageController,
                decoration: const InputDecoration(labelText: 'Details'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter alert details' : null,
              ),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Location'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a location' : null,
              ),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _instructionsController,
                decoration: const InputDecoration(
                  labelText: 'Safety Instructions',
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter instructions' : null,
              ),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<AlertSeverity>(
                initialValue: _severity,
                decoration: const InputDecoration(labelText: 'Severity'),
                items: AlertSeverity.values
                    .map(
                      (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _severity = value);
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            Navigator.of(context).pop(
              EmergencyAlertItem(
                id: 'ea-${DateTime.now().millisecondsSinceEpoch}',
                title: _titleController.text.trim(),
                message: _messageController.text.trim(),
                severity: _severity,
                location: _locationController.text.trim(),
                instructions: _instructionsController.text.trim(),
                affectedMembers: 50,
                confirmationCount: 0,
              ),
            );
          },
          child: const Text('Broadcast'),
        ),
      ],
    );
  }
}
