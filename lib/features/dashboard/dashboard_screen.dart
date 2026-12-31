import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';
import '../../core/models/core_models.dart';
import '../../core/models/user_role.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';

/// Main community dashboard displaying announcements, alerts, emergency contacts,
/// member status, and quick actions.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    this.communityName = 'Oakridge Residents',
    this.announcements,
    this.alerts,
    this.emergencyContacts = _defaultContacts,
    this.members = _defaultMembers,
  });

  final String communityName;
  final List<Announcement>? announcements;
  final List<CommunityAlert>? alerts;
  final List<EmergencyContact> emergencyContacts;
  final List<MemberProfile> members;

  static final List<Announcement> _defaultAnnouncements = [
    Announcement(
      id: 'ann-1',
      title: 'Monthly Safety Briefing',
      body: 'Meet at the community hall this Saturday at 10:00 AM.',
      publishedAt: DateTime(2026, 12, 30, 9, 0),
      authorName: 'Ananya Rao',
      isPinned: true,
    ),
    Announcement(
      id: 'ann-2',
      title: 'Water Supply Maintenance',
      body: 'Scheduled tank cleaning on Sunday from 2:00 PM to 4:00 PM.',
      publishedAt: DateTime(2026, 12, 29, 17, 30),
      authorName: 'Suresh Menon',
    ),
  ];

  static final List<CommunityAlert> _defaultAlerts = [
    CommunityAlert(
      id: 'alt-1',
      title: 'Power Outage — Block C',
      message: 'Maintenance crew dispatched. Backup generator active.',
      severity: AlertSeverity.warning,
      createdAt: DateTime(2026, 12, 31, 8, 15),
      authorId: 'mem-1',
    ),
    CommunityAlert(
      id: 'alt-2',
      title: 'Main Gate Clear',
      message: 'Morning traffic advisory has been resolved.',
      severity: AlertSeverity.info,
      createdAt: DateTime(2026, 12, 31, 7, 45),
      authorId: 'mem-2',
      isResolved: true,
    ),
  ];

  static const List<EmergencyContact> _defaultContacts = [
    EmergencyContact(
      id: 'ec-1',
      name: 'National Emergency',
      phoneNumber: '112',
      category: ContactCategory.police,
      isCommunityWide: true,
    ),
    EmergencyContact(
      id: 'ec-2',
      name: 'City Ambulance',
      phoneNumber: '108',
      category: ContactCategory.medical,
      isCommunityWide: true,
      priority: 2,
    ),
  ];

  static const List<MemberProfile> _defaultMembers = [
    MemberProfile(
      id: 'mem-1',
      fullName: 'Ananya Rao',
      phoneNumber: '+91 98765 43210',
      role: UserRole.coordinator,
      unitOrZone: 'Block B',
      isAvailableToHelp: true,
    ),
    MemberProfile(
      id: 'mem-2',
      fullName: 'Vikram Patel',
      phoneNumber: '+91 98765 11223',
      role: UserRole.member,
      unitOrZone: 'Block A',
      isAvailableToHelp: true,
    ),
    MemberProfile(
      id: 'mem-3',
      fullName: 'Meera Iyer',
      phoneNumber: '+91 98765 99887',
      role: UserRole.admin,
      unitOrZone: 'Block C',
      isAvailableToHelp: false,
    ),
  ];

  Color _severityColor(AlertSeverity severity) => switch (severity) {
        AlertSeverity.critical => AppColors.emergency,
        AlertSeverity.warning => AppColors.warning,
        AlertSeverity.info => AppColors.info,
      };

  void _showActionFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final availableCount = members.where((m) => m.isAvailableToHelp).length;
    final activeAlerts = alerts ?? _defaultAlerts;
    final activeAnnouncements = announcements ?? _defaultAnnouncements;

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CalloraCard(
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  child: const Icon(AppIcons.community, color: AppColors.primary),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Dashboard Overview', style: textTheme.titleLarge),
                      Text(
                        '$communityName • $availableCount available to help',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Quick Actions', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              CalloraPrimaryButton(
                label: 'Send Alert',
                icon: AppIcons.alerts,
                onPressed: () =>
                    _showActionFeedback(context, 'Alert composer opened'),
              ),
              CalloraSecondaryButton(
                label: 'Share Location',
                icon: AppIcons.location,
                onPressed: () =>
                    _showActionFeedback(context, 'Location sharing ready'),
              ),
              CalloraSecondaryButton(
                label: 'Communities',
                icon: AppIcons.community,
                onPressed: () => Navigator.of(context)
                    .pushNamed(AppRoutes.communityOnboarding),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Recent Alerts', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          ...activeAlerts.map(
            (alert) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: CalloraCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      AppIcons.emergency,
                      color: _severityColor(alert.severity),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(alert.title, style: textTheme.titleMedium),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(alert.message, style: textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    Chip(
                      label: Text(
                        alert.isResolved ? 'Resolved' : alert.severity.label,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Community Announcements', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          ...activeAnnouncements.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: CalloraCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      item.isPinned
                          ? Icons.push_pin_outlined
                          : AppIcons.announcement,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title, style: textTheme.titleMedium),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(item.body, style: textTheme.bodyMedium),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            'Posted by ${item.authorName}',
                            style: textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Emergency Contacts', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          ...emergencyContacts.map(
            (contact) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: CalloraCard(
                onTap: () => _showActionFeedback(
                  context,
                  'Dialing ${contact.name} (${contact.phoneNumber})',
                ),
                child: Row(
                  children: [
                    const Icon(AppIcons.contacts, color: AppColors.emergency),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(contact.name, style: textTheme.titleMedium),
                          Text(
                            '${contact.category.label} • ${contact.phoneNumber}',
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.call_outlined),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Member Status', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          ...members.map(
            (member) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: CalloraCard(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: member.isAvailableToHelp
                          ? AppColors.success
                          : AppColors.lightTextSecondary,
                      child: Text(
                        member.fullName.isNotEmpty
                            ? member.fullName[0].toUpperCase()
                            : '?',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(member.fullName, style: textTheme.titleMedium),
                          Text(
                            '${member.role.label} • ${member.unitOrZone}',
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      member.isAvailableToHelp ? 'Available' : 'Away',
                      style: TextStyle(
                        color: member.isAvailableToHelp
                            ? AppColors.success
                            : AppColors.lightTextSecondary,
                        fontWeight: FontWeight.w600,
                      ),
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
