import 'package:material_ui/material_ui.dart';

import '../../core/models/core_models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'emergency_contacts_data.dart';

/// Emergency contacts directory with categories, priority ordering, call/SMS
/// actions, member assignments, and offline access indicator.
class ContactsScreen extends StatefulWidget {
  const ContactsScreen({
    super.key,
    this.initialContacts = defaultDirectoryContacts,
  });

  final List<DirectoryEmergencyContact> initialContacts;

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  late List<DirectoryEmergencyContact> _contacts;
  ContactCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _contacts = List.of(widget.initialContacts)
      ..sort((a, b) => a.priority.compareTo(b.priority));
  }

  List<DirectoryEmergencyContact> get _visibleContacts {
    final list = _selectedCategory == null
        ? _contacts
        : _contacts.where((c) => c.category == _selectedCategory).toList();
    return list..sort((a, b) => a.priority.compareTo(b.priority));
  }

  void _triggerFeedback(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _showAddContactDialog() async {
    final created = await showDialog<DirectoryEmergencyContact>(
      context: context,
      builder: (_) => _AddEmergencyContactDialog(
        nextPriority: _contacts.length + 1,
      ),
    );
    if (created == null || !mounted) return;
    setState(() {
      _contacts = [..._contacts, created]
        ..sort((a, b) => a.priority.compareTo(b.priority));
    });
    _triggerFeedback('Added ${created.name} (cached offline)');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final contacts = _visibleContacts;
    final offlineCount = _contacts.where((c) => c.isOfflineCached).length;

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CalloraCard(
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.emergencyContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  child: const Icon(
                    AppIcons.contacts,
                    color: AppColors.emergency,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Emergency Contacts', style: textTheme.titleLarge),
                      Text(
                        '$offlineCount contacts available offline',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Add contact',
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: _showAddContactDialog,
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
                ...ContactCategory.values.map(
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
          ...contacts.map(
            (contact) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: CalloraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: AppColors.primary,
                          child: Text(
                            '#${contact.priority}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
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
                        if (contact.isOfflineCached)
                          const Tooltip(
                            message: 'Available offline',
                            child: Icon(
                              Icons.offline_pin_outlined,
                              size: 20,
                              color: AppColors.success,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        if (contact.assignedMemberName != null)
                          Expanded(
                            child: Text(
                              'Assigned: ${contact.assignedMemberName}',
                              style: textTheme.labelSmall,
                            ),
                          )
                        else
                          const Spacer(),
                        IconButton(
                          tooltip: 'Call ${contact.name}',
                          icon: const Icon(Icons.call_outlined),
                          onPressed: () => _triggerFeedback(
                            'Calling ${contact.name} (${contact.phoneNumber})',
                          ),
                        ),
                        if (contact.supportsSms)
                          IconButton(
                            tooltip: 'SMS ${contact.name}',
                            icon: const Icon(Icons.sms_outlined),
                            onPressed: () => _triggerFeedback(
                              'Opening SMS to ${contact.name}',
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
    );
  }
}

class _AddEmergencyContactDialog extends StatefulWidget {
  const _AddEmergencyContactDialog({required this.nextPriority});

  final int nextPriority;

  @override
  State<_AddEmergencyContactDialog> createState() =>
      _AddEmergencyContactDialogState();
}

class _AddEmergencyContactDialogState
    extends State<_AddEmergencyContactDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _assigneeController = TextEditingController();
  ContactCategory _category = ContactCategory.family;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _assigneeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Emergency Contact'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Contact Name'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a name' : null,
              ),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone Number'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a phone number' : null,
              ),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _assigneeController,
                decoration: const InputDecoration(
                  labelText: 'Assigned Member (optional)',
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<ContactCategory>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: ContactCategory.values
                    .map(
                      (c) => DropdownMenuItem(value: c, child: Text(c.label)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _category = value);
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
              DirectoryEmergencyContact(
                id: 'dir-${DateTime.now().millisecondsSinceEpoch}',
                name: _nameController.text.trim(),
                phoneNumber: _phoneController.text.trim(),
                category: _category,
                priority: widget.nextPriority,
                assignedMemberName: _assigneeController.text.trim().isEmpty
                    ? null
                    : _assigneeController.text.trim(),
              ),
            );
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
