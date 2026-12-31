import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';
import '../../core/models/user_role.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'announcement_models.dart';

/// Community announcements screen with categories, images, scheduling,
/// pinning, author metadata, and read/unread status.
class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key, this.initialAnnouncements});

  final List<RichAnnouncement>? initialAnnouncements;

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  late List<RichAnnouncement> _announcements;
  AnnouncementCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _announcements = List.of(
      widget.initialAnnouncements ?? defaultRichAnnouncements,
    );
  }

  List<RichAnnouncement> get _visibleAnnouncements {
    final filtered = _selectedCategory == null
        ? _announcements
        : _announcements
            .where((a) => a.category == _selectedCategory)
            .toList();
    return [...filtered]..sort((a, b) {
        if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
        return 0;
      });
  }

  void _toggleRead(String id) {
    setState(() {
      _announcements = _announcements
          .map((a) => a.id == id ? a.copyWith(isRead: !a.isRead) : a)
          .toList();
    });
  }

  void _togglePin(String id) {
    setState(() {
      _announcements = _announcements
          .map((a) => a.id == id ? a.copyWith(isPinned: !a.isPinned) : a)
          .toList();
    });
  }

  Future<void> _showComposeDialog() async {
    final created = await showDialog<RichAnnouncement>(
      context: context,
      builder: (_) => const _ComposeAnnouncementDialog(),
    );
    if (created == null || !mounted) return;
    setState(() => _announcements = [created, ..._announcements]);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Published "${created.title}"')),
    );
  }

  String _formatDate(DateTime date) {
    final hh = date.hour.toString().padLeft(2, '0');
    final mm = date.minute.toString().padLeft(2, '0');
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} $hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final items = _visibleAnnouncements;
    final unreadCount = _announcements.where((a) => !a.isRead).length;

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CalloraCard(
            child: Row(
              children: [
                const Icon(AppIcons.announcement, color: AppColors.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Community & Announcements',
                        style: textTheme.titleLarge,
                      ),
                      Text(
                        '$unreadCount unread updates',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Contact groups',
                  icon: const Icon(Icons.workspaces_outlined),
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.groups),
                ),
                IconButton(
                  tooltip: 'New announcement',
                  icon: const Icon(Icons.add_comment_outlined),
                  onPressed: _showComposeDialog,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = null),
                  ),
                ),
                ...AnnouncementCategory.values.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.xs),
                    child: ChoiceChip(
                      label: Text(category.label),
                      selected: _selectedCategory == category,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = category),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: CalloraCard(
                onTap: () => _toggleRead(item.id),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Chip(
                          label: Text(item.category.label),
                          visualDensity: VisualDensity.compact,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        if (item.isPinned)
                          const Icon(
                            Icons.push_pin,
                            size: 16,
                            color: AppColors.primary,
                          ),
                        const Spacer(),
                        Text(
                          item.isRead ? 'Read' : 'Unread',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: item.isRead
                                ? AppColors.lightTextSecondary
                                : AppColors.primary,
                          ),
                        ),
                        IconButton(
                          tooltip: item.isPinned ? 'Unpin' : 'Pin',
                          icon: Icon(
                            item.isPinned
                                ? Icons.push_pin
                                : Icons.push_pin_outlined,
                            size: 18,
                          ),
                          onPressed: () => _togglePin(item.id),
                        ),
                      ],
                    ),
                    Text(item.title, style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(item.body, style: textTheme.bodyMedium),
                    if (item.imageLabel != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.image_outlined,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              item.imageLabel!,
                              style: textTheme.labelLarge,
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${item.authorName} • ${item.authorRole.label}',
                            style: textTheme.labelSmall,
                          ),
                        ),
                        if (item.scheduledFor != null)
                          Text(
                            'Scheduled: ${_formatDate(item.scheduledFor!)}',
                            style: textTheme.labelSmall,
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

class _ComposeAnnouncementDialog extends StatefulWidget {
  const _ComposeAnnouncementDialog();

  @override
  State<_ComposeAnnouncementDialog> createState() =>
      _ComposeAnnouncementDialogState();
}

class _ComposeAnnouncementDialogState
    extends State<_ComposeAnnouncementDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  AnnouncementCategory _category = AnnouncementCategory.general;
  bool _isPinned = false;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Announcement'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a title' : null,
              ),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _bodyController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Message'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a message' : null,
              ),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<AnnouncementCategory>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: AnnouncementCategory.values
                    .map(
                      (c) => DropdownMenuItem(value: c, child: Text(c.label)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _category = value);
                },
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Pin to top'),
                value: _isPinned,
                onChanged: (v) => setState(() => _isPinned = v ?? false),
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
              RichAnnouncement(
                id: 'ra-${DateTime.now().millisecondsSinceEpoch}',
                title: _titleController.text.trim(),
                body: _bodyController.text.trim(),
                category: _category,
                authorName: 'Ananya Rao',
                authorRole: UserRole.coordinator,
                isPinned: _isPinned,
              ),
            );
          },
          child: const Text('Publish'),
        ),
      ],
    );
  }
}
