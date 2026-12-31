import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'privacy_settings_models.dart';

/// Privacy and permissions console for phone, address, location, medical
/// details, notifications, and family/community visibility.
class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({
    super.key,
    this.initialSettings = const PrivacySettings(),
    this.onSave,
  });

  final PrivacySettings initialSettings;
  final ValueChanged<PrivacySettings>? onSave;

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  late PrivacySettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.initialSettings;
  }

  Widget _buildScopeDropdown({
    required String label,
    required IconData icon,
    required VisibilityScope value,
    required ValueChanged<VisibilityScope> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: DropdownButtonFormField<VisibilityScope>(
        initialValue: value,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
        ),
        items: VisibilityScope.values
            .map(
              (scope) =>
                  DropdownMenuItem(value: scope, child: Text(scope.label)),
            )
            .toList(),
        onChanged: (next) {
          if (next != null) onChanged(next);
        },
      ),
    );
  }

  void _save() {
    widget.onSave?.call(_settings);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        const SnackBar(content: Text('Privacy preferences saved')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy & Permissions')),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CalloraCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.privacy_tip_outlined,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'Profile Visibility',
                        style: textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _buildScopeDropdown(
                    label: 'Phone Number Visibility',
                    icon: Icons.phone_outlined,
                    value: _settings.phoneVisibility,
                    onChanged: (v) => setState(
                      () => _settings = _settings.copyWith(phoneVisibility: v),
                    ),
                  ),
                  _buildScopeDropdown(
                    label: 'Address Visibility',
                    icon: Icons.home_outlined,
                    value: _settings.addressVisibility,
                    onChanged: (v) => setState(
                      () =>
                          _settings = _settings.copyWith(addressVisibility: v),
                    ),
                  ),
                  _buildScopeDropdown(
                    label: 'Live Location Visibility',
                    icon: Icons.location_on_outlined,
                    value: _settings.locationVisibility,
                    onChanged: (v) => setState(
                      () => _settings =
                          _settings.copyWith(locationVisibility: v),
                    ),
                  ),
                  _buildScopeDropdown(
                    label: 'Medical Details Visibility',
                    icon: Icons.medical_information_outlined,
                    value: _settings.medicalVisibility,
                    onChanged: (v) => setState(
                      () =>
                          _settings = _settings.copyWith(medicalVisibility: v),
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
                    child: Text(
                      'Notifications & Data',
                      style: textTheme.titleMedium,
                    ),
                  ),
                  SwitchListTile(
                    title: const Text('Emergency alert notifications'),
                    value: _settings.allowEmergencyNotifications,
                    onChanged: (v) => setState(
                      () => _settings = _settings.copyWith(
                        allowEmergencyNotifications: v,
                      ),
                    ),
                  ),
                  SwitchListTile(
                    title: const Text('Community announcement notifications'),
                    value: _settings.allowCommunityNotifications,
                    onChanged: (v) => setState(
                      () => _settings = _settings.copyWith(
                        allowCommunityNotifications: v,
                      ),
                    ),
                  ),
                  SwitchListTile(
                    title: const Text('Share anonymous usage analytics'),
                    subtitle: const Text('Disabled by default for privacy.'),
                    value: _settings.allowAnalytics,
                    onChanged: (v) => setState(
                      () => _settings = _settings.copyWith(allowAnalytics: v),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            CalloraPrimaryButton(
              label: 'Save Privacy Settings',
              icon: Icons.save_outlined,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
