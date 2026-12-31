import '../../core/models/user_role.dart';

/// Member record managed by community admins and moderators.
class ManagedMember {
  const ManagedMember({
    required this.id,
    required this.name,
    required this.role,
    this.warnings = 0,
  });

  final String id;
  final String name;
  final UserRole role;
  final int warnings;

  ManagedMember addWarning() => ManagedMember(
        id: id,
        name: name,
        role: role,
        warnings: warnings + 1,
      );
}

/// Pending community invitation awaiting moderator review.
class PendingInvitation {
  const PendingInvitation({
    required this.id,
    required this.applicantName,
    required this.area,
  });

  final String id;
  final String applicantName;
  final String area;
}

/// Flagged message or incident report awaiting moderation.
class ModerationReport {
  const ModerationReport({
    required this.id,
    required this.summary,
    required this.reportedBy,
    this.isResolved = false,
  });

  final String id;
  final String summary;
  final String reportedBy;
  final bool isResolved;

  ModerationReport resolve() => ModerationReport(
        id: id,
        summary: summary,
        reportedBy: reportedBy,
        isResolved: true,
      );
}
