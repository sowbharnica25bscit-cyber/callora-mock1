import 'package:material_ui/material_ui.dart';

import '../../core/models/user_role.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'admin_models.dart';

/// Role-based admin and moderator console for managing members, invitations,
/// warnings, reports, settings, and announcement permissions.
class AdminToolsScreen extends StatefulWidget {
  const AdminToolsScreen({
    super.key,
    this.currentRole = UserRole.admin,
  });

  final UserRole currentRole;

  @override
  State<AdminToolsScreen> createState() => _AdminToolsScreenState();
}

class _AdminToolsScreenState extends State<AdminToolsScreen> {
  bool _allowMemberAnnouncements = false;
  bool _requireInviteApproval = true;

  List<ManagedMember> _members = const [
    ManagedMember(id: 'm1', name: 'Vikram Patel', role: UserRole.member),
    ManagedMember(id: 'm2', name: 'Ananya Rao', role: UserRole.coordinator),
  ];

  List<PendingInvitation> _invitations = const [
    PendingInvitation(
      id: 'inv-1',
      applicantName: 'Karthik Nair',
      area: 'Block B',
    ),
  ];

  List<ModerationReport> _reports = const [
    ModerationReport(
      id: 'rep-1',
      summary: 'Unverified utility rumor in Oakridge East Group',
      reportedBy: 'Meera Iyer',
    ),
  ];

  void _warnMember(String id) {
    setState(() {
      _members =
          _members.map((m) => m.id == id ? m.addWarning() : m).toList();
    });
  }

  void _handleInvitation(String id, {required bool approved}) {
    final invite = _invitations.firstWhere((i) => i.id == id);
    setState(() {
      _invitations = _invitations.where((i) => i.id != id).toList();
      if (approved) {
        _members = [
          ..._members,
          ManagedMember(
            id: 'mem-${invite.id}',
            name: invite.applicantName,
            role: UserRole.member,
          ),
        ];
      }
    });
  }

  void _resolveReport(String id) {
    setState(() {
      _reports = _reports.map((r) => r.id == id ? r.resolve() : r).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    if (!widget.currentRole.canManageCommunity) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin & Moderator Tools')),
        body: const Center(
          child: Padding(
            padding: AppSpacing.screenPadding,
            child: CalloraCard(
              child: Text(
                'Access restricted to community admins and moderators.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Admin & Moderator Tools')),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Pending Invitations', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            if (_invitations.isEmpty)
              const CalloraCard(child: Text('No pending invitations.'))
            else
              ..._invitations.map(
                (invite) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: CalloraCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                invite.applicantName,
                                style: textTheme.titleMedium,
                              ),
                              Text(invite.area, style: textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              _handleInvitation(invite.id, approved: false),
                          child: const Text('Decline'),
                        ),
                        FilledButton(
                          onPressed: () =>
                              _handleInvitation(invite.id, approved: true),
                          child: const Text('Approve'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: AppSpacing.lg),
            Text('Members & Warnings', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            ..._members.map(
              (member) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: CalloraCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(member.name, style: textTheme.titleMedium),
                            Text(
                              '${member.role.label} • Warnings: ${member.warnings}',
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => _warnMember(member.id),
                        icon: const Icon(
                          Icons.warning_amber_outlined,
                          size: 18,
                          color: AppColors.warning,
                        ),
                        label: const Text('Warn'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Moderation Reports', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            ..._reports.map(
              (report) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: CalloraCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(report.summary, style: textTheme.titleMedium),
                            Text(
                              'Reported by ${report.reportedBy}',
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      report.isResolved
                          ? const Chip(label: Text('Resolved'))
                          : FilledButton(
                              onPressed: () => _resolveReport(report.id),
                              child: const Text('Resolve'),
                            ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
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
                      'Community & Announcement Permissions',
                      style: textTheme.titleMedium,
                    ),
                  ),
                  SwitchListTile(
                    title: const Text('Allow members to post announcements'),
                    value: _allowMemberAnnouncements,
                    onChanged: (v) =>
                        setState(() => _allowMemberAnnouncements = v),
                  ),
                  SwitchListTile(
                    title: const Text('Require approval for new invitations'),
                    value: _requireInviteApproval,
                    onChanged: (v) =>
                        setState(() => _requireInviteApproval = v),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
