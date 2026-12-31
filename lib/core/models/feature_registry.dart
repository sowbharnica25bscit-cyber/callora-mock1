/// High-level descriptor for a core Callora feature.
class FeatureDefinition {
  const FeatureDefinition({
    required this.id,
    required this.title,
    required this.summary,
  });

  final String id;
  final String title;
  final String summary;
}

/// Canonical list of core features supported by Callora.
const List<FeatureDefinition> calloraCoreFeatures = [
  FeatureDefinition(
    id: 'community_management',
    title: 'Community Management',
    summary: 'Create, join, and coordinate local neighborhood groups.',
  ),
  FeatureDefinition(
    id: 'member_profiles',
    title: 'Member Profiles',
    summary: 'Keep member contact details, zones, and roles up to date.',
  ),
  FeatureDefinition(
    id: 'emergency_contacts',
    title: 'Emergency Contacts',
    summary: 'Quick access to personal and community emergency numbers.',
  ),
  FeatureDefinition(
    id: 'alerts',
    title: 'Alerts',
    summary: 'Broadcast time-sensitive safety and utility alerts.',
  ),
  FeatureDefinition(
    id: 'announcements',
    title: 'Announcements',
    summary: 'Share pinned notices, meetings, and neighborhood updates.',
  ),
  FeatureDefinition(
    id: 'location_sharing',
    title: 'Location Sharing',
    summary: 'Opt-in, time-limited location sharing during emergencies.',
  ),
  FeatureDefinition(
    id: 'rbac',
    title: 'Role-Based Access',
    summary: 'Structured permissions for members, coordinators, and admins.',
  ),
];
