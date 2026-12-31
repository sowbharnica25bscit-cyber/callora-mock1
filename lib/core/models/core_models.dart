import 'user_role.dart';

/// Represents a local community managed in Callora.
class Community {
  const Community({
    required this.id,
    required this.name,
    required this.area,
    required this.memberCount,
    this.description = '',
    this.joinCode,
  });

  final String id;
  final String name;
  final String area;
  final int memberCount;
  final String description;
  final String? joinCode;
}

/// Profile information for a Callora community member.
class MemberProfile {
  const MemberProfile({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    required this.role,
    this.unitOrZone = '',
    this.isAvailableToHelp = true,
  });

  final String id;
  final String fullName;
  final String phoneNumber;
  final UserRole role;
  final String unitOrZone;
  final bool isAvailableToHelp;
}

/// Categories for personal and community emergency contacts.
enum ContactCategory {
  medical('Medical'),
  fire('Fire'),
  police('Police'),
  neighborhoodWatch('Neighborhood Watch'),
  family('Family');

  const ContactCategory(this.label);

  final String label;
}

/// Represents an emergency contact entry.
class EmergencyContact {
  const EmergencyContact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.category,
    this.isCommunityWide = false,
    this.priority = 1,
  });

  final String id;
  final String name;
  final String phoneNumber;
  final ContactCategory category;
  final bool isCommunityWide;
  final int priority;
}

/// Severity level for community alerts.
enum AlertSeverity {
  info('Info'),
  warning('Warning'),
  critical('Critical');

  const AlertSeverity(this.label);

  final String label;
}

/// Represents an alert broadcast to a community.
class CommunityAlert {
  const CommunityAlert({
    required this.id,
    required this.title,
    required this.message,
    required this.severity,
    required this.createdAt,
    required this.authorId,
    this.isResolved = false,
  });

  final String id;
  final String title;
  final String message;
  final AlertSeverity severity;
  final DateTime createdAt;
  final String authorId;
  final bool isResolved;
}

/// Represents a non-urgent community announcement.
class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.publishedAt,
    required this.authorName,
    this.isPinned = false,
  });

  final String id;
  final String title;
  final String body;
  final DateTime publishedAt;
  final String authorName;
  final bool isPinned;
}

/// Represents an opt-in, time-bounded location sharing session.
class LocationShareSession {
  const LocationShareSession({
    required this.id,
    required this.memberId,
    required this.startedAt,
    required this.expiresAt,
    required this.sharedWithCommunityId,
    this.isActive = true,
  });

  final String id;
  final String memberId;
  final DateTime startedAt;
  final DateTime expiresAt;
  final String sharedWithCommunityId;
  final bool isActive;

  bool isExpiredAt(DateTime now) => !isActive || now.isAfter(expiresAt);
}
