# Callora — Local Community Coordination & Emergency Contacts

**Callora** is a Flutter mobile application built to help neighborhoods, residential complexes, and volunteer groups coordinate effectively, share timely updates, and reach trusted emergency contacts quickly.

## Features
- **Splash & Onboarding Flow**
  - Animated splash screen that resolves authentication and onboarding status automatically.
  - 3-step onboarding explaining community coordination, emergency contacts, and safety alerts.
- **Authentication**
  - Email/password, phone number, and Google sign-in flows.
  - Input validation, loading states, inline error feedback, and password recovery dialog.
- **Community Onboarding**
  - Join existing communities via invite code or invitation link.
  - Search nearby groups or create a new community with an auto-generated join code.
- **Member Profiles**
  - Editable name, avatar photo selector, phone number, address/neighbourhood, emergency relationship, and medical notes.
  - Built-in toggles for phone visibility, emergency medical sharing, and alert-time location sharing.
- **Community Dashboard**
  - Central overview of community status, quick actions, recent alerts, pinned announcements, emergency contacts, and member availability.
- **Emergency Contacts Directory**
  - Categorized contacts (Medical, Fire, Police, Neighborhood Watch, Family) sorted by priority.
  - One-tap Call and SMS actions, member assignments, and offline-cached access.
- **Contact Groups**
  - Role-gated management to organize members and emergency contacts into Neighbourhood, Family, Building, and Volunteer groups.
- **Community Announcements**
  - Text posts with media previews, categories, scheduling, pinning, author metadata, and read/unread status tracking.
- **Emergency Alerts**
  - Urgent broadcast workflow with severity levels (Info, Warning, Critical), location, safety instructions, affected counts, and "Confirm Safe" tracking.
- **Live Safety Status Check-In**
  - Members can mark themselves **Safe**, **Need Assistance**, or **Unavailable** with optional notes during active incidents.
- **Push Notifications & Messaging**
  - Topic-based notification toggles for emergency alerts, announcements, group messages, invitations, and account activity.
  - Private and group chat threads with read receipts, image attachments, timestamps, safety policy notice, and message flagging.
- **Community Map & Safe Locations**
  - Visualizes community boundaries, meeting points, shelters, verified safe locations, and active incident markers with category filters.
- **Admin & Moderator Tools**
  - Approve or decline pending invitations, issue member warnings, resolve moderation reports, and manage announcement permissions.

- **Privacy, Accessibility & Offline Support**
  - Granular visibility controls (Only Me, Family Only, Community) for phone, address, location, and medical details.
  - Localization support for English (LTR), Tamil (LTR), and Arabic (RTL), plus adjustable text scaling and screen-reader labels.
  - Serialized offline snapshot caching for emergency contacts, recent announcements, and incident instructions.
  - Centralized error handling, loading/empty/error state views, and opt-in PII-redacted analytics.

## End Users

- **Local Residents & Neighbors** — stay informed through community announcements, safety alerts, and one-tap emergency contacts.
- **Families & Households** — organize trusted family contact groups, share medical notes selectively, and check in during incidents.
- **Community Coordinators & Volunteers** — manage contact groups, coordinate meeting points and shelters, broadcast alerts, and assist members who mark **Need Assistance**.
- **Community Admins & Moderators** — approve/decline invitations, assign roles, moderate messages and reports, issue warnings, and configure announcement permissions.

## Technical Flow

```mermaid
flowchart TD
    A["Splash Screen\n(SessionResolver)"] --> B{Session Status}
    B -->|Unauthenticated| C["Auth Screen\n(Email / Phone / Google)"]
    B -->|Needs Onboarding| D["3-Step Onboarding"]
    B -->|Authenticated| E["Home Shell\n(Bottom Navigation)"]
    C --> D
    D --> E
    D --> F["Community Onboarding\n(Invite Code / Link / Search / Create)"]
    F --> E
    E --> G["Dashboard\n(Alerts, Announcements, Status, Quick Actions)"]
    E --> H["Community & Announcements\n(Pin, Schedule, Read Status)"]
    E --> I["Emergency Contacts\n(Priority, Call/SMS, Offline Cache)"]
    E --> J["Alerts & Safety Check-In\n(Severity, Confirm Safe)"]
    E --> K["Profile & Privacy\n(Visibility Scopes, Medical Notes)"]
    E --> L["Settings\n(Push Topics, Language/RTL, Accessibility)"]
    E --> M["Additional Routes\n(Groups, Messaging, Map, Admin Tools)"]
```

1. **Startup & Routing:** `CalloraApp` loads light/dark `CalloraTheme` and routes through `AppRouter`, starting at `SplashScreen`. `SessionResolver` checks auth/onboarding status and redirects to Auth, Onboarding, or `HomeShell`.
2. **Authentication & Community Setup:** Users authenticate via `AuthService` (Email/Password, Phone, or Google) with validation and recovery, complete onboarding, and join or create a community using an invite code, link, or search.
3. **State & Core Services:** Feature screens consume local services for push notifications (`NotificationService`), offline JSON snapshots (`OfflineCacheService`), opt-in PII-redacted analytics/error logging (`TelemetryService`), and localization (`CalloraLocalizations`, including RTL Arabic).
4. **Role-Based Coordination:** `UserRole` (`Member`, `Coordinator`, `Admin`) gates community management, contact groups, announcements, and moderation tools.
5. **Emergency Readiness:** Members can broadcast/confirm alerts, update live safety status (**Safe**, **Need Assistance**, **Unavailable**), inspect meeting points/shelters on the community map, and access cached emergency contacts offline.

## Tech Stack & Project Structure

```text
lib/
├── app/            # App entry, navigation shell, and named router
├── core/           # Constants, localization, models, services, theme, widgets
└── features/       # admin, alerts, auth, community, contacts, dashboard,
                    # groups, map, messaging, onboarding, privacy, profile,
                    # safety, settings, splash
```

## Getting Started

```bash
flutter pub get
flutter analyze lib test
flutter test
flutter run
flutter build apk --release
```

## Release Artifacts

- Android release APK: `build/app/outputs/flutter-apk/app-release.apk`
- Release configuration & checklist: `docs/release-checklist.md`