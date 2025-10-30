# StatusPro - WhatsApp Status Saver (Flutter)

A full-stack Flutter Android app scaffold for saving and managing WhatsApp Statuses with modern UI and clean architecture. Includes placeholders for onboarding, home (images/videos), preview, saved, favorites, menu, and direct message.

This repo includes a ready-to-run Flutter app skeleton and backend instructions to connect Firebase (or Supabase/Appwrite).

## Features in this scaffold

- Flutter 3 Material You design, bottom navigation, FAB for Direct Message
- Status grid with Hero animations and preview (images pinch-to-zoom, videos with controls)
- Pages: Splash → Home (Images/Videos) → Preview, Saved, Favorites, Menu, Direct Message
- Riverpod-ready structure (simple ChangeNotifier for media scanning for now)
- Placeholders for Auto Save, Theme switch (Light/Dark/AMOLED), and settings sync

## Quick start

1) Prerequisites
- Install Flutter SDK: https://flutter.dev/docs/get-started/install
- Android Studio / Android SDK for Android builds

2) Get dependencies
```
flutter pub get
```

3) Run the app (Android or Web)
```
flutter run -d android
# or
flutter run -d chrome
```

Notes:
- Platform folders (android/ios/web/macos/windows/linux) are not committed. Flutter will generate missing ones as needed (`flutter create .` if required).
- The media scanner initially looks in an app-local folder for demo purposes. See “Status scanning” below.

## Status scanning (Android)

WhatsApp statuses live in one of the following paths (Android):
- Legacy: /WhatsApp/Media/.Statuses
- Newer (scoped storage): Android/data/com.whatsapp/files/Media/.Statuses

Accessing Android/data requires the Storage Access Framework (SAF). This scaffold ships with a basic local folder scan for demo. To enable real status access:
- Use a SAF plugin (e.g., `saf` or `file_picker`) to let the user pick the `.Statuses` directory
- Persist the picked URI and read items from it
- Optional: request `MANAGE_EXTERNAL_STORAGE` only if compliant with Play policies

Code to extend: lib/src/services/media_service.dart

## Direct Message without saving contact

Implemented via url_launcher:
- Enter phone number
- Opens https://wa.me/<number> in WhatsApp

## Firebase backend (optional)

Use Firebase for:
- Auth (Google/Email)
- Cloud backup (saved/favorites metadata)
- Realtime settings sync (theme, auto-save, accent color)

Suggested collections:
```
users/{userId}/favorites/{mediaId}
users/{userId}/saved/{mediaId}
users/{userId}/settings  # document: { theme, autoSaveEnabled, accentColor }
```

Setup steps:
1) Create Firebase project
2) Add Android app, set package name (e.g., com.example.statuspro)
3) Add SHA-1/256 if using Google sign-in
4) Download google-services.json into android/app/
5) Add iOS/Web if needed and follow platform setup guides
6) Enable Authentication providers and create Firestore rules

Packages already included:
- firebase_core, firebase_auth, cloud_firestore, firebase_storage

Initialize Firebase in main():
- Replace main() with async init and call Firebase.initializeApp() after adding platform configs.

## Roadmap

- Implement real status scanning via SAF and permissions
- Hive/Drift local DB for metadata (favorites, saved, recents)
- Auto Save toggle + background worker
- Theming (Light/Dark/AMOLED + accent color)
- Cloud backup sync
- Search (date/filename)
- Ads integration (AdMob) or IAP

## Project structure

- lib/src/app.dart — App entry with theming and router
- lib/src/routing/routes.dart — go_router routes
- lib/src/core/ — Theme, models
- lib/src/features/ — Screens and UI
- lib/src/services/ — Media scanning and future data services

## License

For personal or commercial use. Ensure compliance with WhatsApp/Google Play policies when interacting with user data and storage paths.
