import 'package:material_ui/material_ui.dart';

import '../../core/models/user_role.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'member_profile_data.dart';

/// Editable member profile screen with photo selector, emergency info, and privacy toggles.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.initialProfile = _defaultProfile,
    this.onSave,
  });

  final EditableMemberProfile initialProfile;
  final ValueChanged<EditableMemberProfile>? onSave;

  static const EditableMemberProfile _defaultProfile = EditableMemberProfile(
    fullName: 'Ananya Rao',
    phoneNumber: '+91 98765 43210',
    neighbourhood: 'Oakridge Block B',
    emergencyRelationship: 'Sister — Priya Rao',
    medicalNotes: 'No known allergies',
    role: UserRole.coordinator,
  );

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _neighbourhoodController;
  late final TextEditingController _relationshipController;
  late final TextEditingController _medicalController;

  late int _avatarIndex;
  late bool _showPhoneToMembers;
  late bool _shareMedicalNotesInEmergency;
  late bool _allowLocationDuringAlerts;

  static const List<Color> _avatarPalette = [
    AppColors.primary,
    AppColors.secondary,
    Color(0xFF7C3AED),
    AppColors.warning,
  ];

  @override
  void initState() {
    super.initState();
    final p = widget.initialProfile;
    _nameController = TextEditingController(text: p.fullName);
    _phoneController = TextEditingController(text: p.phoneNumber);
    _neighbourhoodController = TextEditingController(text: p.neighbourhood);
    _relationshipController =
        TextEditingController(text: p.emergencyRelationship);
    _medicalController = TextEditingController(text: p.medicalNotes);
    _avatarIndex = p.avatarIndex.clamp(0, _avatarPalette.length - 1);
    _showPhoneToMembers = p.showPhoneToMembers;
    _shareMedicalNotesInEmergency = p.shareMedicalNotesInEmergency;
    _allowLocationDuringAlerts = p.allowLocationDuringAlerts;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _neighbourhoodController.dispose();
    _relationshipController.dispose();
    _medicalController.dispose();
    super.dispose();
  }

  void _cycleAvatarPhoto() {
    setState(() {
      _avatarIndex = (_avatarIndex + 1) % _avatarPalette.length;
    });
  }

  void _saveProfile() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final updated = widget.initialProfile.copyWith(
      fullName: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      neighbourhood: _neighbourhoodController.text.trim(),
      emergencyRelationship: _relationshipController.text.trim(),
      medicalNotes: _medicalController.text.trim(),
      avatarIndex: _avatarIndex,
      showPhoneToMembers: _showPhoneToMembers,
      shareMedicalNotesInEmergency: _shareMedicalNotesInEmergency,
      allowLocationDuringAlerts: _allowLocationDuringAlerts,
    );

    widget.onSave?.call(updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final currentInitials = EditableMemberProfile(
      fullName: _nameController.text,
      phoneNumber: '',
      neighbourhood: '',
      emergencyRelationship: '',
    ).initials;

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CalloraCard(
              child: Row(
                children: [
                  Semantics(
                    label: 'Member photograph avatar',
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: _avatarPalette[_avatarIndex],
                      child: Text(
                        currentInitials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Member Profile', style: textTheme.titleLarge),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          widget.initialProfile.role.label,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _cycleAvatarPhoto,
                    icon: const Icon(Icons.photo_camera_outlined, size: 18),
                    label: const Text('Photo'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            CalloraCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Personal Details', style: textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    onChanged: (_) => setState(() {}),
                    validator: (value) => (value ?? '').trim().isEmpty
                        ? 'Enter your full name'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      prefixIcon: Icon(Icons.phone_outlined),
                    ),
                    validator: (value) => (value ?? '').trim().isEmpty
                        ? 'Enter your phone number'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextFormField(
                    controller: _neighbourhoodController,
                    decoration: const InputDecoration(
                      labelText: 'Address / Neighbourhood',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextFormField(
                    controller: _relationshipController,
                    decoration: const InputDecoration(
                      labelText: 'Emergency Relationship',
                      prefixIcon: Icon(Icons.family_restroom_outlined),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextFormField(
                    controller: _medicalController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Medical Notes',
                      hintText: 'Allergies, conditions, or medications',
                      prefixIcon: Icon(Icons.medical_information_outlined),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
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
                    child: Text('Privacy Settings', style: textTheme.titleMedium),
                  ),
                  SwitchListTile(
                    title: const Text('Show phone number to members'),
                    value: _showPhoneToMembers,
                    onChanged: (value) =>
                        setState(() => _showPhoneToMembers = value),
                  ),
                  SwitchListTile(
                    title: const Text('Share medical notes in emergencies'),
                    value: _shareMedicalNotesInEmergency,
                    onChanged: (value) =>
                        setState(() => _shareMedicalNotesInEmergency = value),
                  ),
                  SwitchListTile(
                    title: const Text('Allow location sharing during alerts'),
                    value: _allowLocationDuringAlerts,
                    onChanged: (value) =>
                        setState(() => _allowLocationDuringAlerts = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            CalloraPrimaryButton(
              label: 'Save Profile',
              icon: Icons.save_outlined,
              onPressed: _saveProfile,
            ),
          ],
        ),
      ),
    );
  }
}
