import '../../core/models/core_models.dart';

/// Detailed emergency alert supporting location, safety instructions,
/// affected members, and confirmation tracking.
class EmergencyAlertItem {
  const EmergencyAlertItem({
    required this.id,
    required this.title,
    required this.message,
    required this.severity,
    required this.location,
    required this.instructions,
    required this.affectedMembers,
    required this.confirmationCount,
    this.isConfirmedByMe = false,
    this.isResolved = false,
  });

  final String id;
  final String title;
  final String message;
  final AlertSeverity severity;
  final String location;
  final String instructions;
  final int affectedMembers;
  final int confirmationCount;
  final bool isConfirmedByMe;
  final bool isResolved;

  EmergencyAlertItem toggleConfirm() {
    final nextConfirmed = !isConfirmedByMe;
    return EmergencyAlertItem(
      id: id,
      title: title,
      message: message,
      severity: severity,
      location: location,
      instructions: instructions,
      affectedMembers: affectedMembers,
      confirmationCount:
          nextConfirmed ? confirmationCount + 1 : confirmationCount - 1,
      isConfirmedByMe: nextConfirmed,
      isResolved: isResolved,
    );
  }
}

const List<EmergencyAlertItem> defaultEmergencyAlerts = [
  EmergencyAlertItem(
    id: 'ea-1',
    title: 'Gas Leak Reported — Block C',
    message: 'Maintenance team notified and evacuating ground floor.',
    severity: AlertSeverity.critical,
    location: 'Block C Basement, Oakridge',
    instructions: 'Avoid open flames, move upwind to the north park gate.',
    affectedMembers: 42,
    confirmationCount: 28,
  ),
  EmergencyAlertItem(
    id: 'ea-2',
    title: 'Power Outage Advisory',
    message: 'Scheduled backup generator cutover in progress.',
    severity: AlertSeverity.warning,
    location: 'Oakridge East Wing',
    instructions: 'Keep elevators clear until power stabilizes.',
    affectedMembers: 68,
    confirmationCount: 51,
  ),
];
