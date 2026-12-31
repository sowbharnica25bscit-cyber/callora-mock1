/// Audience scope controlling who can view sensitive profile details.
enum VisibilityScope {
  onlyMe('Only Me'),
  familyOnly('Family Only'),
  community('Community');

  const VisibilityScope(this.label);

  final String label;
}

/// Consolidated privacy and permission preferences for a Callora member.
class PrivacySettings {
  const PrivacySettings({
    this.phoneVisibility = VisibilityScope.familyOnly,
    this.addressVisibility = VisibilityScope.familyOnly,
    this.locationVisibility = VisibilityScope.onlyMe,
    this.medicalVisibility = VisibilityScope.familyOnly,
    this.allowEmergencyNotifications = true,
    this.allowCommunityNotifications = true,
    this.allowAnalytics = false,
  });

  final VisibilityScope phoneVisibility;
  final VisibilityScope addressVisibility;
  final VisibilityScope locationVisibility;
  final VisibilityScope medicalVisibility;
  final bool allowEmergencyNotifications;
  final bool allowCommunityNotifications;
  final bool allowAnalytics;

  PrivacySettings copyWith({
    VisibilityScope? phoneVisibility,
    VisibilityScope? addressVisibility,
    VisibilityScope? locationVisibility,
    VisibilityScope? medicalVisibility,
    bool? allowEmergencyNotifications,
    bool? allowCommunityNotifications,
    bool? allowAnalytics,
  }) {
    return PrivacySettings(
      phoneVisibility: phoneVisibility ?? this.phoneVisibility,
      addressVisibility: addressVisibility ?? this.addressVisibility,
      locationVisibility: locationVisibility ?? this.locationVisibility,
      medicalVisibility: medicalVisibility ?? this.medicalVisibility,
      allowEmergencyNotifications:
          allowEmergencyNotifications ?? this.allowEmergencyNotifications,
      allowCommunityNotifications:
          allowCommunityNotifications ?? this.allowCommunityNotifications,
      allowAnalytics: allowAnalytics ?? this.allowAnalytics,
    );
  }
}
