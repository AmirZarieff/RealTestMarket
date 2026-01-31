# Team Setup Guide - RecycleMate App

This guide will help you set up the RecycleMate project after cloning from GitHub.

---

## Prerequisites

Make sure you have installed:
- **Flutter SDK** (latest stable version)
- **Dart SDK** (comes with Flutter)
- **Android Studio** or **VS Code** with Flutter extension
- **Node.js** and **npm** (for Firebase CLI)
- **Git**

---

## Setup Steps

### 1. Clone the Repository

```bash
git clone <repository-url>
cd recyclemate_app
```

### 2. Install Flutter Dependencies

```bash
flutter pub get
```

### 3. Firebase Configuration

#### Option A: Get config file from team (Recommended)

1. Ask the team lead for the `google-services.json` file
2. Place it in `android/app/google-services.json`
3. Run Flutter:
   ```bash
   flutter run
   ```

#### Option B: Configure your own Firebase project

1. Install Firebase CLI:
   ```bash
   npm install -g firebase-tools
   ```

2. Login to Firebase:
   ```bash
   firebase login
   ```

3. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

4. Configure Firebase (select the existing project):
   ```bash
   flutterfire configure
   ```
   - Select the **mobile-app-development-94ed7** project (or the team's Firebase project)
   - Select Android and iOS platforms

### 4. Set Up Firestore Indexes

The app requires specific Firestore indexes. You'll see error messages with links when you first run the app. 

**Required indexes:**
1. Collection: `recycling_activities`
   - Fields: `userId` (Ascending), `date` (Descending)

2. Collection: `recycling_activities`
   - Fields: `userId` (Ascending), `date` (Ascending)

**To create indexes:**
- Click the error link from the app, OR
- Go to Firebase Console → Firestore Database → Indexes → Create Index
- Wait 1-2 minutes for indexes to build

### 5. Run the App

```bash
# Run on connected device/emulator
flutter run

# Or specify platform
flutter run -d windows
flutter run -d chrome
flutter run -d android
```

---

## Troubleshooting

### PowerShell Execution Policy Error

If you get "scripts is disabled on this system" error:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### FlutterFire not found

Add Dart pub cache to PATH:

```powershell
$env:Path += ";C:\Users\<YourUsername>\AppData\Local\Pub\Cache\bin"
```

### Firebase not initialized error

Make sure you have:
1. `google-services.json` in `android/app/` folder
2. Run `flutterfire configure` successfully
3. `lib/firebase_options.dart` file exists

### Firestore permission denied

Update Firestore Security Rules in Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /recycling_activities/{activityId} {
      allow read, write: if true;  // For development only
    }
  }
}
```

---

## Project Structure

```
recyclemate_app/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── models/
│   │   └── recycling_activity.dart        # Data model
│   ├── services/
│   │   └── recycling_activity_service.dart # Firestore operations
│   └── screens/
│       ├── activity_tracker_screen.dart    # CRUD screen
│       ├── progress_summary_screen.dart    # Charts & analytics
│       └── home_screen.dart               # Home screen
├── android/
│   └── app/
│       └── google-services.json           # Firebase config (NOT in repo)
└── pubspec.yaml                           # Dependencies
```

---

## Key Features Implemented

1. **Activity Tracker (CRUD)**
   - Create, read, update, delete recycling activities
   - Material types: Plastic, Glass, Paper, Cans, E-Waste, Clothes
   - Auto-calculate points based on weight

2. **Progress Summary**
   - Weekly, Monthly, All-Time views
   - Pie chart for material breakdown
   - Total weight, points, and activity statistics

3. **Firebase Integration**
   - Firestore for data storage
   - Real-time data synchronization
   - User-specific data (userId: 'demo_user')

---

## Need Help?

Contact the team lead or check:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- Project README files in the parent directory

---

**Last Updated:** January 31, 2026
