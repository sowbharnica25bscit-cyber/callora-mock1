import '../../core/models/user_role.dart';

/// Editable member profile details including emergency and privacy settings.
class EditableMemberProfile {
  const EditableMemberProfile({
    required this.fullName,
    required this.phoneNumber,
    required this.neighbourhood,
    required this.emergencyRelationship,
    this.medicalNotes = '',
    this.avatarIndex = 0,
    this.role = UserRole.member,
    this.showPhoneToMembers = true,
    this.shareMedicalNotesInEmergency = true,
    this.allowLocationDuringAlerts = false,
  });

  final String fullName;
  final String phoneNumber;
  final String neighbourhood;
  final String emergencyRelationship;
  final String medicalNotes;
  final int avatarIndex;
  final UserRole role;
  final bool showPhoneToMembers;
  final bool shareMedicalNotesInEmergency;
  final bool allowLocationDuringAlerts;

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'C';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  EditableMemberProfile copyWith({
    String? fullName,
    String? phoneNumber,
    String? neighbourhood,
    String? emergencyRelationship,
    String? medicalNotes,
    int? avatarIndex,
    UserRole? role,
    bool? showPhoneToMembers,
    bool? shareMedicalNotesInEmergency,
    bool? allowLocationDuringAlerts,
  }) {
    return EditableMemberProfile(
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      neighbourhood: neighbourhood ?? this.neighbourhood,
      emergencyRelationship:
          emergencyRelationship ?? this.emergencyRelationship,
      medicalNotes: medicalNotes ?? this.medicalNotes,
      avatarIndex: avatarIndex ?? this.avatarIndex,
      role: role ?? this.role,
      showPhoneToMembers: showPhoneToMembers ?? this.showPhoneToMembers,
      shareMedicalNotesInEmergency:
          shareMedicalNotesInEmergency ?? this.shareMedicalNotesInEmergency,
      allowLocationDuringAlerts:
          allowLocationDuringAlerts ?? this.allowLocationDuringAlerts,
    );
  }
}
