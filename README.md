<div align="center">

<img src="https://raw.githubusercontent.com/ShekharRoyJPG/Abhyas/main/assets/icons/abhyas-icon-1024.png" alt="Abhyas App Icon" width="110" />

# Abhyas

**A calm, local-first Habit, Study & Exam Tracker for Android and Windows.**

[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20Windows-8B5CF6?style=for-the-badge)](https://github.com/ShekharRoyJPG/Abhyas/releases)
[![Offline First](https://img.shields.io/badge/Offline--First-SQLite%20WAL-22C55E?style=for-the-badge)](#what-is-abhyas)
[![Privacy](https://img.shields.io/badge/Telemetry-Zero%20Ads%20%2F%20No%20Tracking-38BDF8?style=for-the-badge)](#privacy--data-safety)
[![Version](https://img.shields.io/badge/Release-v1.0.1-F97316?style=for-the-badge)](https://github.com/ShekharRoyJPG/Abhyas/releases)

[Download Latest Release](https://github.com/ShekharRoyJPG/Abhyas/releases) Â· [Screenshots](#screenshots) Â· [Features](#core-features) Â· [Feedback](mailto:shekharroy5292@gmail.com)

</div>

---

## What's New in v1.0.1

* **Fantasy Night Dashboard:** Added the layered crescent moon & castle night background with dark navy/purple glassmorphism.
* **Purple Glow & Hierarchy:** Updated progress ring, Day Streak badge, quick-action tiles, gradient selected date pill, translucent habit icon badges, and glowing underlined bottom navigation.

---

## Screenshots

<div align="center">

| Today Dashboard | Habits & Pillars | Stats & Insights | Settings |
| :---: | :---: | :---: | :---: |
| <img src="https://raw.githubusercontent.com/ShekharRoyJPG/Abhyas/main/screenshots/01_today.jpg" alt="Today Dashboard" width="210" /> | <img src="https://raw.githubusercontent.com/ShekharRoyJPG/Abhyas/main/screenshots/02_habits.jpg" alt="Habits & Pillars" width="210" /> | <img src="https://raw.githubusercontent.com/ShekharRoyJPG/Abhyas/main/screenshots/03_stats.jpg" alt="Stats & Insights" width="210" /> | <img src="https://raw.githubusercontent.com/ShekharRoyJPG/Abhyas/main/screenshots/04_settings.jpg" alt="Settings" width="210" /> |

</div>

---

## What Is Abhyas?

**Abhyas** is a fast, distraction-free habit and study tracker built for daily consistency and serious exam preparation across **Android** and **Windows**.

* **Local-First & Instant:** Powered by an embedded SQLite database in WAL mode â€” launches straight into your Today screen with zero internet or account required.
* **Privacy-Focused:** Zero ads, zero analytics, and zero third-party telemetry. Your data stays on your device.
* **Calm Cosmic Design:** Glassmorphic dark-purple UI with support for Light, Dark, and pure-black AMOLED modes, custom accent colors, bundled offline fonts, and adjustable card styles.
* **Adaptive Everywhere:** Thumb-friendly bottom navigation on phones, keyboard-first shortcuts (`Ctrl+K` command palette, `Ctrl+1â€“4`, `?` help) and `NavigationRail` on Windows.

---

## Core Features

### 1. 13 Habit Tracking Modes
* **Checkbox** (one-tap done)
* **Count** (steppers, quick chips, long-press custom entry)
* **Limit (`atMost`)** (stay under a daily cap)
* **Live Timer** & **Pomodoro** (wall-clock persistent across restarts)
* **Time Range** (midnight-safe start/end + break minutes)
* **Measurement** (weight, sleep hours, protein, etc.)
* **Rating (1â€“5)**, **Checklist**, **Choice**, **Text**, **Quit / Avoid**, and **Linked** totals
* Includes **Minimum Version** fallbacks, **If-Then cues**, and **Follow-on habit stacking**

### 2. Night-Owl Day Logic & Streak Protection
* Configurable **Logical Day Rollover** (`00:00`â€“`06:00`, default `04:00`) so late-night study sessions count toward the evening in progress.
* **Streak Protection:** Skip days with notes, weekly rest-day allowance, earned **Freeze Tokens**, and date-range pause/vacation mode.

### 3. Exam, Study & Fitness Modules
* **Syllabus Tracker:** Subjects, chapters, status progression, and annual/monthly hour goals.
* **Mocks & Error Notebook:** Section-wise mock log, accuracy %, and spaced-revisit error notes.
* **Study Doubts & Priority Mock Alerts:** Text/photo doubts with daily reminders until resolved, plus silent or loud alarm-style mock alerts.
* **Gym & 1RM:** Progressive overload tracking with automatic **Epley 1RM** calculation and PR detection.
* **Exam Countdown & Planner:** Track exam target by **Exact Date** or **Estimated Month** (`Est. May 2027`) with a live countdown banner on the Today screen.

### 4. Smart Reminders & Reliability Center
* Multiple reminders per habit with **Done / Skip / Snooze** actions directly from notifications.
* Optional **Alarm-style** high-importance channel.
* Built-in **Reminder Reliability Center** on Android to verify notification permissions, exact alarms, battery optimization, and OEM auto-start settings.

### 5. Starter Packs, Backups & Optional Sync
* **39 Bundled Starter Packs** (SSC CGL/CHSL, NEET, JEE, GATE, Banking, UPSC, CAT, Coding, Gym, Daily Life, and modular Add-ons).
* **Full Backups & Export:** JSON snapshots, per-table CSV exports, 6-sheet Excel (`.xlsx`) import/export, and **automatic weekly backups** (JSON + per-table CSV, last 5 kept, with 1-tap Restore and Remove).
* **10 Android Home-Screen Widgets** via `home_widget`.
* **Optional Bring-Your-Own-Firebase Sync:** Paste your own Firebase config to sync across Android and Windows with zero vendor lock-in.

---

## Download & Install

Grab the latest builds from the **[Releases](https://github.com/ShekharRoyJPG/Abhyas/releases)** page:

| Platform | File | Notes |
| :--- | :--- | :--- |
| **Android (Modern 64-bit phones)** | `Abhyas-arm64-v8a.apk` | Recommended for most Android devices |
| **Android (32-bit ARM)** | `Abhyas-armeabi-v7a.apk` | For older 32-bit Android phones |
| **Android (x86_64)** | `Abhyas-x86_64.apk` | For emulators / x86 tablets |
| **Windows (64-bit)** | `Abhyas-Windows-x64.zip` | Extract and run `habit_tracker.exe` |

> **Note on Security Prompts:** Because these community release builds are not signed with a paid enterprise certificate, Windows SmartScreen (*"Windows protected your PC"* â†’ *More info* â†’ *Run anyway*) or Android (*Install unknown apps*) may show a standard one-time prompt.

---

## Privacy & Data Safety

* All data is stored locally in SQLite on your device.
* Cloud Sync is **100% optional** and connects only to your own Firebase project if you configure it.
* No analytics SDKs, no crash trackers, and no ads.

---

<div align="center">

Made with care by **Shekhar Roy** Â· [shekharroy5292@gmail.com](mailto:shekharroy5292@gmail.com)

</div>

