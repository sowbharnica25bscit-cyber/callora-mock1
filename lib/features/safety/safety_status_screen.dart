import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'safety_status_models.dart';

/// Live incident safety check-in screen where members mark themselves safe,
/// needing assistance, or unavailable.
class SafetyStatusScreen extends StatefulWidget {
  const SafetyStatusScreen({super.key, this.initialCheckIns});

  final List<MemberSafetyCheckIn>? initialCheckIns;

  @override
  State<SafetyStatusScreen> createState() => _SafetyStatusScreenState();
}

class _SafetyStatusScreenState extends State<SafetyStatusScreen> {
  final _noteController = TextEditingController();
  late List<MemberSafetyCheckIn> _checkIns;
  SafetyStatus _myStatus = SafetyStatus.safe;

  @override
  void initState() {
    super.initState();
    _checkIns = List.of(widget.initialCheckIns ?? buildDefaultCheckIns());
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Color _statusColor(SafetyStatus status) => switch (status) {
        SafetyStatus.safe => AppColors.success,
        SafetyStatus.needAssistance => AppColors.emergency,
        SafetyStatus.unavailable => AppColors.lightTextSecondary,
      };

  IconData _statusIcon(SafetyStatus status) => switch (status) {
        SafetyStatus.safe => Icons.check_circle_outline,
        SafetyStatus.needAssistance => Icons.sos_outlined,
        SafetyStatus.unavailable => Icons.help_outline,
      };

  void _updateMyStatus(SafetyStatus status) {
    final note = _noteController.text.trim();
    setState(() {
      _myStatus = status;
      final updated = MemberSafetyCheckIn(
        memberId: 'self',
        memberName: 'You',
        zone: 'Block B',
        status: status,
        updatedAt: DateTime.now(),
        note: note,
      );
      _checkIns = [
        updated,
        ..._checkIns.where((c) => c.memberId != 'self'),
      ];
      _noteController.clear();
    });
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text('Safety status updated: ${status.label}')),
      );
  }

  int _countFor(SafetyStatus status) =>
      _checkIns.where((c) => c.status == status).length;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Live Safety Status')),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CalloraCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Update Your Status', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Current status: ${_myStatus.label}',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    controller: _noteController,
                    decoration: const InputDecoration(
                      labelText: 'Optional note',
                      hintText: 'Share location or assistance details',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      CalloraPrimaryButton(
                        label: 'Mark Safe',
                        icon: Icons.check_circle_outline,
                        onPressed: () => _updateMyStatus(SafetyStatus.safe),
                      ),
                      CalloraSecondaryButton(
                        label: 'Need Assistance',
                        icon: Icons.sos_outlined,
                        onPressed: () =>
                            _updateMyStatus(SafetyStatus.needAssistance),
                      ),
                      CalloraSecondaryButton(
                        label: 'Unavailable',
                        icon: Icons.help_outline,
                        onPressed: () =>
                            _updateMyStatus(SafetyStatus.unavailable),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: SafetyStatus.values.map((status) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xxs,
                    ),
                    child: CalloraCard(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: Column(
                        children: [
                          Text(
                            '${_countFor(status)}',
                            style: textTheme.headlineMedium?.copyWith(
                              color: _statusColor(status),
                            ),
                          ),
                          Text(
                            status.label,
                            textAlign: TextAlign.center,
                            style: textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Community Check-Ins', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            ..._checkIns.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: CalloraCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        _statusIcon(entry.status),
                        color: _statusColor(entry.status),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${entry.memberName} • ${entry.zone}',
                              style: textTheme.titleMedium,
                            ),
                            Text(
                              entry.status.label,
                              style: TextStyle(
                                color: _statusColor(entry.status),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (entry.note.isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.xxs),
                              Text(entry.note, style: textTheme.bodyMedium),
                            ],
                          ],
                        ),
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
