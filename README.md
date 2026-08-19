# Task Manager

Offline-first Flutter task manager for creating, organizing, and completing personal tasks. Tasks are stored locally in Isar so the app stays usable without a network connection, then synchronized to Cloud Firestore when the device is online.

## Tech Stack

- Flutter and Dart (null safety)
- BLoC (`flutter_bloc`) for presentation state
- Firebase Authentication (email/password)
- Cloud Firestore for remote task storage
- Isar (`isar_community`) for local task persistence
- Freezed and `json_serializable` for immutable models
- Dio for reusable HTTP client configuration
- SharedPreferences for lightweight session and theme preferences
- GetIt for dependency injection
- `connectivity_plus` for connectivity monitoring
- `go_router` for navigation and auth redirects

## Architecture

The app uses feature-first clean architecture:

```text
Presentation (screens, widgets, BLoC)
        ↓
Domain (entities, use cases, repository contracts)
        ↓
Data (Isar, Firestore, Firebase Auth, SyncService)
```

Widgets never talk to Firestore or Isar. BLoCs call use cases. Repositories own persistence and sync metadata.

## Offline Synchronization

```text
Isar (source of truth for the UI)
   ↓ pending create / update / delete
Connectivity restored
   ↓
SyncService retries pending operations
   ↓
Cloud Firestore (`users/{userId}/tasks/{taskId}`)
   ↓
Local rows marked synced (or kept pending on failure)
```

- Local search, filters, and sorting never query Firestore.
- Offline deletes are hidden immediately and removed from Isar only after the remote delete succeeds (unless the task was never synced).
- Conflicts use last-write-wins on `lastModifiedAt`. Pending local operations are not overwritten by a remote pull.

## Setup

```bash
flutter pub get
```

### Firebase

This project is configured for Firebase project `taskmanager-1ef1d` via [`lib/firebase_options.dart`](lib/firebase_options.dart).

1. Enable **Email/Password** in Firebase Authentication.
2. Create a Cloud Firestore database.
3. Deploy rules from [`firestore.rules`](firestore.rules):

```bash
npx -y firebase-tools@latest deploy --only firestore:rules
```

4. Android already includes `android/app/google-services.json`. For a new Firebase app, run FlutterFire CLI:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Client API keys in `firebase_options.dart` are expected for Flutter apps. Do not commit service-account private keys.

## Code Generation

After changing Freezed, JSON, or Isar models:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Do not edit generated `*.freezed.dart` or `*.g.dart` files.

## Running

```bash
flutter run
```

Android minSdk is 23. Sign in or register with email/password, then create tasks. Turn on airplane mode to verify offline create/edit/delete and restart persistence.

## Testing

```bash
flutter test
```

Coverage includes task serialization, local search/filter/sort, repository offline behavior, sync uploads, Auth/Task BLoCs, and widget validation for login, empty list, and add-task.

## Theme

Light, Dark, and System modes are available from the task list overflow menu. The choice is stored in SharedPreferences (not credentials).
