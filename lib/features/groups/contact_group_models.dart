/// Categories supported for organizing members and emergency contacts.
enum ContactGroupType {
  neighbourhood('Neighbourhood'),
  family('Family'),
  building('Building'),
  volunteer('Volunteer');

  const ContactGroupType(this.label);

  final String label;
}

/// Group containing community members and assigned emergency contacts.
class ContactGroup {
  const ContactGroup({
    required this.id,
    required this.name,
    required this.type,
    required this.memberNames,
    required this.contactNames,
  });

  final String id;
  final String name;
  final ContactGroupType type;
  final List<String> memberNames;
  final List<String> contactNames;
}

const List<ContactGroup> defaultContactGroups = [
  ContactGroup(
    id: 'grp-1',
    name: 'Oakridge East Block',
    type: ContactGroupType.neighbourhood,
    memberNames: ['Ananya Rao', 'Vikram Patel', 'Meera Iyer'],
    contactNames: ['Oakridge Watch Desk', 'National Emergency'],
  ),
  ContactGroup(
    id: 'grp-2',
    name: 'Rao Household',
    type: ContactGroupType.family,
    memberNames: ['Ananya Rao', 'Priya Rao'],
    contactNames: ['City Ambulance', 'Dr. Rao Clinic'],
  ),
  ContactGroup(
    id: 'grp-3',
    name: 'Tower B Residents',
    type: ContactGroupType.building,
    memberNames: ['Suresh Menon', 'Ananya Rao'],
    contactNames: ['Local Fire Station'],
  ),
  ContactGroup(
    id: 'grp-4',
    name: 'First Aid Volunteers',
    type: ContactGroupType.volunteer,
    memberNames: ['Ananya Rao', 'Karthik Nair'],
    contactNames: ['City Ambulance', 'National Emergency'],
  ),
];
