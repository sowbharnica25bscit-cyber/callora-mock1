import '../../core/models/user_role.dart';

/// Categories for community announcements.
enum AnnouncementCategory {
  general('General'),
  safety('Safety'),
  maintenance('Maintenance'),
  events('Events');

  const AnnouncementCategory(this.label);

  final String label;
}

/// Rich community announcement with media placeholder, scheduling, pinning,
/// author metadata, and read state.
class RichAnnouncement {
  const RichAnnouncement({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.authorName,
    required this.authorRole,
    this.imageLabel,
    this.scheduledFor,
    this.isPinned = false,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final AnnouncementCategory category;
  final String authorName;
  final UserRole authorRole;
  final String? imageLabel;
  final DateTime? scheduledFor;
  final bool isPinned;
  final bool isRead;

  RichAnnouncement copyWith({
    bool? isPinned,
    bool? isRead,
  }) {
    return RichAnnouncement(
      id: id,
      title: title,
      body: body,
      category: category,
      authorName: authorName,
      authorRole: authorRole,
      imageLabel: imageLabel,
      scheduledFor: scheduledFor,
      isPinned: isPinned ?? this.isPinned,
      isRead: isRead ?? this.isRead,
    );
  }
}

final List<RichAnnouncement> defaultRichAnnouncements = [
  RichAnnouncement(
    id: 'ra-1',
    title: 'Monthly Safety Briefing',
    body:
        'Join us at the community hall for emergency drill walkthroughs and Q&A.',
    category: AnnouncementCategory.safety,
    authorName: 'Ananya Rao',
    authorRole: UserRole.coordinator,
    imageLabel: 'Community Hall Map',
    isPinned: true,
    scheduledFor: DateTime(2027, 1, 2, 10, 0),
  ),
  const RichAnnouncement(
    id: 'ra-2',
    title: 'Water Tank Maintenance',
    body: 'Block A & B water supply will pause briefly from 2:00 PM to 4:00 PM.',
    category: AnnouncementCategory.maintenance,
    authorName: 'Meera Iyer',
    authorRole: UserRole.admin,
    isRead: true,
  ),
  RichAnnouncement(
    id: 'ra-3',
    title: 'New Year Community Clean-Up',
    body: 'Volunteers gather at the north park entrance with gloves provided.',
    category: AnnouncementCategory.events,
    authorName: 'Vikram Patel',
    authorRole: UserRole.coordinator,
    imageLabel: 'North Park Flyer',
    scheduledFor: DateTime(2027, 1, 5, 8, 30),
  ),
];
