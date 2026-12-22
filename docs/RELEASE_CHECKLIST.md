# Abhyas — Release & Store Checklist

- **App Name:** Abhyas (`Practice, every day.`)
- **Developer:** Shekhar (`shekharroy5292@gmail.com`)
- **Android Package ID:** `com.shekhar.abhyas`

## 1. Android (Google Play Store)
1. **Release Signing:** Create an upload keystore (`keytool -genkey ...`) and configure `android/key.properties` before uploading to Play Console (debug signing is currently set for local APK testing).
2. **Build Commands:**
   - Play Store App Bundle: `flutter build appbundle`
   - Direct-install split APKs: `flutter build apk --split-per-abi`
3. **Special Permission Declarations (Play Console → App content):**
   - `SCHEDULE_EXACT_ALARM`: Declared for user-configured habit reminders and alarms.
   - `USE_FULL_SCREEN_INTENT`: Declared for Alarm-style habit reminders (with Android 14+ graceful fallback to heads-up notifications if revoked).
4. **Data Safety Form:**
   - **Data collected:** None by the developer. No analytics, ads, or telemetry SDKs.
   - **Storage:** All habits, logs, backups, and PINs stay on-device (SQLite + `flutter_secure_storage`).
   - **Optional Cloud Sync:** Off by default. If enabled, data is sent only to the user's own Firebase project using their pasted config.
5. **Screenshots:** Capture phone & tablet screenshots of Today (AMOLED), Habit Detail (heatmap + calendar), Stats/Dashboard, New Habit, Settings → Cloud Sync, and Home-Screen Widgets.

## 2. Windows Desktop
- **Build Command:** `flutter build windows`
- **Output Directory:** `build\windows\x64\runner\Release\`
- **Installer Recommendation:**
  - **Portable ZIP:** Zip `build\windows\x64\runner\Release\` for zero-install / no-admin-rights use.
  - **Installer (.exe) or MSIX:** Use **Inno Setup** (creates Start Menu shortcut, desktop icon, and clean uninstaller without requiring code-signing certificates for personal use) or the Flutter `msix` package (best if publishing to Microsoft Store or enterprise sideloading with a trusted certificate).
