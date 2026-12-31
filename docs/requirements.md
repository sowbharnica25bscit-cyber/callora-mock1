# Callora — Requirements & Core Features

## Vision

Callora helps local neighborhoods, residential complexes, and volunteer groups coordinate effectively and reach trusted emergency contacts quickly.

## Core Features

1. **Community Management**
   - Create, join, and manage local communities and sub-groups.
   - View community details, neighborhood zones, and member counts.
   - Manage join codes and membership approval requests.

2. **Member Profiles**
   - Maintain contact details, apartment/zone info, availability status, and emergency notes.
   - Display assigned community role clearly to other members.
   - Control visibility of personal contact information.

3. **Emergency Contacts**
   - Store prioritized personal and community-wide emergency contacts.
   - Group contacts by category (Medical, Fire, Police, Neighborhood Watch, Family).
   - Support one-tap calling and quick sharing of contact details.

4. **Alerts**
   - Broadcast urgent safety, weather, utility, or medical alerts with severity levels (`info`, `warning`, `critical`).
   - Track active vs. resolved alert status and timestamps.
   - Allow members to acknowledge alerts or request assistance.

5. **Announcements**
   - Publish non-urgent community updates, meetings, and maintenance notices.
   - Support pinned announcements and category filtering.

6. **Location Sharing**
   - Opt-in, time-bounded location sharing during emergencies or group coordination.
   - Clear active-sharing indicator with instant stop control.
   - Users choose exactly which community or emergency contacts can view their location.

7. **Role-Based Access Control (RBAC)**

| Capability | Member | Coordinator | Admin |
| :--- | :---: | :---: | :---: |
| View community & directory | Yes | Yes | Yes |
| Manage personal profile & emergency contacts | Yes | Yes | Yes |
| Toggle opt-in location sharing | Yes | Yes | Yes |
| Post announcements | No | Yes | Yes |
| Broadcast community alerts | No | Yes | Yes |
| Manage community settings & approvals | No | Yes | Yes |
| Assign or revoke member roles | No | No | Yes |

## Non-Functional Requirements

- **Accessibility:** Clear contrast ratios, scalable text, semantic labels, and minimum 48dp touch targets.
- **Theme Support:** Full light and dark mode compatibility.
- **Privacy:** Location sharing is disabled by default and strictly opt-in with expiration.
