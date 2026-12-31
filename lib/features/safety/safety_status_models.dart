/// Live member safety check-in status during an incident.
enum SafetyStatus {
  safe('Safe'),
  needAssistance('Need Assistance'),
  unavailable('Unavailable');

  const SafetyStatus(this.label);

  final String label;
}

/// Represents a member's latest incident safety check-in.
class MemberSafetyCheckIn {
  const MemberSafetyCheckIn({
    required this.memberId,
    required this.memberName,
    required this.zone,
    required this.status,
    required this.updatedAt,
    this.note = '',
  });

  final String memberId;
  final String memberName;
  final String zone;
  final SafetyStatus status;
  final DateTime updatedAt;
  final String note;
}

List<MemberSafetyCheckIn> buildDefaultCheckIns() => [
      MemberSafetyCheckIn(
        memberId: 'mem-1',
        memberName: 'Ananya Rao',
        zone: 'Block B',
        status: SafetyStatus.safe,
        updatedAt: DateTime(2026, 12, 31, 9, 25),
        note: 'At home with family.',
      ),
      MemberSafetyCheckIn(
        memberId: 'mem-2',
        memberName: 'Vikram Patel',
        zone: 'Block C',
        status: SafetyStatus.needAssistance,
        updatedAt: DateTime(2026, 12, 31, 9, 22),
        note: 'Power out on 3rd floor; elderly neighbor needs help.',
      ),
      MemberSafetyCheckIn(
        memberId: 'mem-3',
        memberName: 'Meera Iyer',
        zone: 'Block A',
        status: SafetyStatus.unavailable,
        updatedAt: DateTime(2026, 12, 31, 8, 50),
      ),
    ];
