import '../../core/models/core_models.dart';

/// Rich emergency contact entry supporting priority ordering, SMS,
/// member assignments, and offline caching.
class DirectoryEmergencyContact {
  const DirectoryEmergencyContact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.category,
    required this.priority,
    this.assignedMemberName,
    this.isOfflineCached = true,
    this.supportsSms = true,
  });

  final String id;
  final String name;
  final String phoneNumber;
  final ContactCategory category;
  final int priority;
  final String? assignedMemberName;
  final bool isOfflineCached;
  final bool supportsSms;

  DirectoryEmergencyContact copyWith({
    String? name,
    String? phoneNumber,
    ContactCategory? category,
    int? priority,
    String? assignedMemberName,
    bool? isOfflineCached,
    bool? supportsSms,
  }) {
    return DirectoryEmergencyContact(
      id: id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      assignedMemberName: assignedMemberName ?? this.assignedMemberName,
      isOfflineCached: isOfflineCached ?? this.isOfflineCached,
      supportsSms: supportsSms ?? this.supportsSms,
    );
  }
}

/// Default offline-capable emergency contacts sorted by priority.
const List<DirectoryEmergencyContact> defaultDirectoryContacts = [
  DirectoryEmergencyContact(
    id: 'dir-1',
    name: 'National Emergency',
    phoneNumber: '112',
    category: ContactCategory.police,
    priority: 1,
    assignedMemberName: 'All Members',
  ),
  DirectoryEmergencyContact(
    id: 'dir-2',
    name: 'City Ambulance',
    phoneNumber: '108',
    category: ContactCategory.medical,
    priority: 2,
    assignedMemberName: 'Ananya Rao',
  ),
  DirectoryEmergencyContact(
    id: 'dir-3',
    name: 'Local Fire Station',
    phoneNumber: '101',
    category: ContactCategory.fire,
    priority: 3,
    assignedMemberName: 'Vikram Patel',
  ),
  DirectoryEmergencyContact(
    id: 'dir-4',
    name: 'Oakridge Watch Desk',
    phoneNumber: '+91 98765 00112',
    category: ContactCategory.neighborhoodWatch,
    priority: 4,
    assignedMemberName: 'Meera Iyer',
  ),
];
