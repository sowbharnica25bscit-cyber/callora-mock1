/// Role-based access levels within a Callora community.
enum UserRole {
  member('Member'),
  coordinator('Coordinator'),
  admin('Admin');

  const UserRole(this.label);

  final String label;

  /// Whether this role can publish community-wide announcements.
  bool get canPostAnnouncements => this == coordinator || this == admin;

  /// Whether this role can broadcast community alerts.
  bool get canBroadcastAlerts => this == coordinator || this == admin;

  /// Whether this role can manage community settings and join requests.
  bool get canManageCommunity => this == coordinator || this == admin;

  /// Whether this role can promote or demote member roles.
  bool get canManageRoles => this == admin;
}
