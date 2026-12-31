import 'package:material_ui/material_ui.dart';

import '../../core/models/user_role.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'contact_group_models.dart';

/// Allows admins/coordinators to organize members and emergency contacts into
/// neighbourhood, family, building, and volunteer groups.
class ContactGroupsScreen extends StatefulWidget {
  const ContactGroupsScreen({
    super.key,
    this.currentRole = UserRole.admin,
    this.initialGroups = defaultContactGroups,
  });

  final UserRole currentRole;
  final List<ContactGroup> initialGroups;

  @override
  State<ContactGroupsScreen> createState() => _ContactGroupsScreenState();
}

class _ContactGroupsScreenState extends State<ContactGroupsScreen> {
  late List<ContactGroup> _groups;
  ContactGroupType? _selectedType;

  @override
  void initState() {
    super.initState();
    _groups = List.of(widget.initialGroups);
  }

  List<ContactGroup> get _visibleGroups => _selectedType == null
      ? _groups
      : _groups.where((g) => g.type == _selectedType).toList();

  IconData _groupIcon(ContactGroupType type) => switch (type) {
        ContactGroupType.neighbourhood => Icons.location_city_outlined,
        ContactGroupType.family => Icons.family_restroom_outlined,
        ContactGroupType.building => Icons.apartment_outlined,
        ContactGroupType.volunteer => Icons.volunteer_activism_outlined,
      };

  Future<void> _showCreateGroupDialog() async {
    final created = await showDialog<ContactGroup>(
      context: context,
      builder: (_) => const _CreateGroupDialog(),
    );
    if (created == null || !mounted) return;
    setState(() => _groups = [..._groups, created]);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Created group "${created.name}"')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final canManage = widget.currentRole.canManageCommunity;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Groups'),
        actions: [
          if (canManage)
            IconButton(
              tooltip: 'Create group',
              icon: const Icon(Icons.group_add_outlined),
              onPressed: _showCreateGroupDialog,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.xs),
                    child: ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedType == null,
                      onSelected: (_) => setState(() => _selectedType = null),
                    ),
                  ),
                  ...ContactGroupType.values.map(
                    (type) => Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.xs),
                      child: ChoiceChip(
                        label: Text(type.label),
                        selected: _selectedType == type,
                        onSelected: (_) => setState(() => _selectedType = type),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            if (!canManage)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.md),
                child: CalloraCard(
                  child: Row(
                    children: [
                      Icon(Icons.lock_outline, color: AppColors.warning),
                      SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          'Only admins and coordinators can create or edit groups.',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ..._visibleGroups.map(
              (group) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: CalloraCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _groupIcon(group.type),
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(group.name, style: textTheme.titleMedium),
                                Text(
                                  '${group.type.label} Group',
                                  style: textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          Chip(
                            label: Text('${group.memberNames.length} members'),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Members: ${group.memberNames.join(', ')}',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Row(
                        children: [
                          const Icon(
                            AppIcons.contacts,
                            size: 16,
                            color: AppColors.emergency,
                          ),
                          const SizedBox(width: AppSpacing.xxs),
                          Expanded(
                            child: Text(
                              'Emergency: ${group.contactNames.join(', ')}',
                              style: textTheme.labelSmall,
                            ),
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
      ),
    );
  }
}

class _CreateGroupDialog extends StatefulWidget {
  const _CreateGroupDialog();

  @override
  State<_CreateGroupDialog> createState() => _CreateGroupDialogState();
}

class _CreateGroupDialogState extends State<_CreateGroupDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  ContactGroupType _type = ContactGroupType.neighbourhood;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Contact Group'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Group Name'),
              validator: (v) =>
                  (v ?? '').trim().isEmpty ? 'Enter a group name' : null,
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<ContactGroupType>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Group Type'),
              items: ContactGroupType.values
                  .map(
                    (t) => DropdownMenuItem(value: t, child: Text(t.label)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _type = value);
              },
            ),
          ],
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
              ContactGroup(
                id: 'grp-${DateTime.now().millisecondsSinceEpoch}',
                name: _nameController.text.trim(),
                type: _type,
                memberNames: const ['Ananya Rao'],
                contactNames: const ['National Emergency'],
              ),
            );
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}
