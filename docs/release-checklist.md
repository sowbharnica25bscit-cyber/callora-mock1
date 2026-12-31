# Callora Release Preparation Checklist

## Store Metadata

- **App Name:** Callora
- **Bundle / Application ID:** `com.callora.callora`
- **Version:** `1.0.0+1` (`pubspec.yaml`)
- **Short Description:** Local community coordination, emergency contacts, and safety alerts.
- **Category:** Utilities / Social / Lifestyle
- **Privacy Summary:** Location sharing is disabled by default and strictly opt-in. Analytics are disabled by default and redact PII fields.

## Permissions Declared

### Android (`android/app/src/main/AndroidManifest.xml`)
- `INTERNET` — community sync, messaging, and alerts
- `POST_NOTIFICATIONS` — urgent emergency alerts and announcements
- `ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION` — opt-in emergency location sharing and community map

### iOS (`ios/Runner/Info.plist`)
- `NSLocationWhenInUseUsageDescription`
- `NSCameraUsageDescription`

## Signing Configuration

- **Android:** Before Play Store upload, generate an upload keystore (`keytool -genkey ...`), configure `android/key.properties` (git-ignored), and replace the debug `signingConfig` in `android/app/build.gradle.kts`. Never commit keystore files or passwords.
- **iOS:** Configure Apple Developer team signing and provisioning profile in Xcode (`ios/Runner.xcworkspace`) on macOS.

## Build Commands

- **Android Release APK:** `flutter build apk --release`
- **Android App Bundle (Play Store):** `flutter build appbundle --release`
- **iOS IPA (macOS + Xcode required):** `flutter build ipa --release`

## Final Smoke Test Checklist

- [ ] Splash screen resolves startup state cleanly
- [ ] Email, phone, and Google authentication flows validate inputs and show errors
- [ ] Onboarding and community join/create flows complete without errors
- [ ] Emergency contacts remain visible offline with Call/SMS actions
- [ ] Emergency alerts display severity, instructions, and safety confirmations
- [ ] Push notification topic toggles and privacy settings persist cleanly
