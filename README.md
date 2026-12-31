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