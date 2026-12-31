import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';
import '../../core/models/core_models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';

enum _CommunityOnboardingMode { join, search, create }

/// Allows users to join a community via invite code/link, search, or create one.
class CommunityOnboardingScreen extends StatefulWidget {
  const CommunityOnboardingScreen({
    super.key,
    this.availableCommunities = _defaultCommunities,
    this.onCommunityReady,
  });

  final List<Community> availableCommunities;
  final ValueChanged<Community>? onCommunityReady;

  static const List<Community> _defaultCommunities = [
    Community(
      id: 'com-oak',
      name: 'Oakridge Residents',
      area: 'North Oakridge',
      memberCount: 142,
      joinCode: 'OAK-4821',
    ),
    Community(
      id: 'com-maple',
      name: 'Maple Park Watch',
      area: 'Maple Park',
      memberCount: 89,
      joinCode: 'MAP-1904',
    ),
    Community(
      id: 'com-lake',
      name: 'Lakeview Helpers',
      area: 'East Lakeview',
      memberCount: 64,
      joinCode: 'LAK-7732',
    ),
  ];

  @override
  State<CommunityOnboardingScreen> createState() =>
      _CommunityOnboardingScreenState();
}

class _CommunityOnboardingScreenState extends State<CommunityOnboardingScreen> {
  final _inviteController = TextEditingController();
  final _searchController = TextEditingController();
  final _createNameController = TextEditingController();
  final _createAreaController = TextEditingController();
  final _createDescController = TextEditingController();
  final _createFormKey = GlobalKey<FormState>();

  _CommunityOnboardingMode _mode = _CommunityOnboardingMode.join;
  String? _inviteError;
  String _searchQuery = '';

  @override
  void dispose() {
    _inviteController.dispose();
    _searchController.dispose();
    _createNameController.dispose();
    _createAreaController.dispose();
    _createDescController.dispose();
    super.dispose();
  }

  /// Extracts a normalized invite code from either a raw code or a join link.
  static String? extractInviteCode(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;

    final uri = Uri.tryParse(trimmed);
    if (uri != null && uri.hasScheme && uri.pathSegments.isNotEmpty) {
      final candidate = uri.pathSegments.last.trim().toUpperCase();
      return candidate.length >= 4 ? candidate : null;
    }

    final normalized = trimmed.toUpperCase();
    return normalized.length >= 4 ? normalized : null;
  }

  void _complete(Community community, String message) {
    widget.onCommunityReady?.call(community);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
    if (widget.onCommunityReady == null) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    }
  }

  void _joinByInvite() {
    final code = extractInviteCode(_inviteController.text);
    if (code == null) {
      setState(() => _inviteError = 'Enter a valid invite code or link');
      return;
    }

    final match = widget.availableCommunities
        .where((c) => c.joinCode?.toUpperCase() == code)
        .firstOrNull;
    if (match == null) {
      setState(() => _inviteError = 'No community found for code "$code"');
      return;
    }

    setState(() => _inviteError = null);
    _complete(match, 'Joined ${match.name}');
  }

  void _createCommunity() {
    if (!(_createFormKey.currentState?.validate() ?? false)) return;

    final name = _createNameController.text.trim();
    final area = _createAreaController.text.trim();
    final prefix = name
        .replaceAll(RegExp(r'[^A-Za-z]'), '')
        .toUpperCase()
        .padRight(3, 'X')
        .substring(0, 3);
    final code = '$prefix-${1000 + name.length * 73}';

    final created = Community(
      id: 'com-${name.toLowerCase().replaceAll(' ', '-')}',
      name: name,
      area: area,
      memberCount: 1,
      description: _createDescController.text.trim(),
      joinCode: code,
    );

    _complete(created, 'Created ${created.name} (code: $code)');
  }

  List<Community> get _filteredCommunities {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return widget.availableCommunities;
    return widget.availableCommunities
        .where(
          (c) =>
              c.name.toLowerCase().contains(query) ||
              c.area.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Join or Create Community')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Connect with your local community',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Use an invite code, paste an invitation link, search nearby groups, or start your own.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              SegmentedButton<_CommunityOnboardingMode>(
                segments: const [
                  ButtonSegment(
                    value: _CommunityOnboardingMode.join,
                    label: Text('Invite'),
                    icon: Icon(Icons.key_outlined),
                  ),
                  ButtonSegment(
                    value: _CommunityOnboardingMode.search,
                    label: Text('Search'),
                    icon: Icon(Icons.search),
                  ),
                  ButtonSegment(
                    value: _CommunityOnboardingMode.create,
                    label: Text('Create'),
                    icon: Icon(Icons.add_circle_outline),
                  ),
                ],
                selected: {_mode},
                onSelectionChanged: (selection) => setState(() {
                  _mode = selection.first;
                  _inviteError = null;
                }),
              ),
              const SizedBox(height: AppSpacing.lg),
              switch (_mode) {
                _CommunityOnboardingMode.join => _buildJoinCard(),
                _CommunityOnboardingMode.search => _buildSearchSection(),
                _CommunityOnboardingMode.create => _buildCreateCard(),
              },
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildJoinCard() {
    return CalloraCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CalloraTextField(
            controller: _inviteController,
            label: 'Invite code or invitation link',
            hintText: 'OAK-4821 or https://callora.app/join/OAK-4821',
            prefixIcon: Icons.link,
          ),
          if (_inviteError != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              _inviteError!,
              style: const TextStyle(color: AppColors.emergency),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          CalloraPrimaryButton(
            label: 'Join Community',
            icon: AppIcons.community,
            onPressed: _joinByInvite,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    final results = _filteredCommunities;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            labelText: 'Search communities',
            hintText: 'Search by name or neighborhood',
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (value) => setState(() => _searchQuery = value),
        ),
        const SizedBox(height: AppSpacing.md),
        if (results.isEmpty)
          const CalloraCard(
            child: Center(
              child: Text('No communities match your search.'),
            ),
          )
        else
          ...results.map(
            (community) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: CalloraCard(
                child: Row(
                  children: [
                    const Icon(AppIcons.community, color: AppColors.primary),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            community.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            '${community.area} • ${community.memberCount} members',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          _complete(community, 'Joined ${community.name}'),
                      child: const Text('Join'),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCreateCard() {
    return CalloraCard(
      child: Form(
        key: _createFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _createNameController,
              decoration: const InputDecoration(
                labelText: 'Community Name',
                hintText: 'e.g. Riverside Neighbors',
                prefixIcon: Icon(AppIcons.community),
              ),
              validator: (value) => (value ?? '').trim().isEmpty
                  ? 'Enter a community name'
                  : null,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _createAreaController,
              decoration: const InputDecoration(
                labelText: 'Neighborhood or Area',
                hintText: 'e.g. West Riverside',
                prefixIcon: Icon(AppIcons.location),
              ),
              validator: (value) => (value ?? '').trim().isEmpty
                  ? 'Enter a neighborhood or area'
                  : null,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _createDescController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
                hintText: 'Share what this community coordinates',
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            CalloraPrimaryButton(
              label: 'Create Community',
              onPressed: _createCommunity,
            ),
          ],
        ),
      ),
    );
  }
}
