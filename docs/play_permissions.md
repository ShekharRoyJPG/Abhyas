# Google Play Permissions Justification — Abhyas (`com.shekhar.abhyas`)

Abhyas is local-first with zero analytics, zero ads, and no developer-run backend.

| Permission | Declared | Why It Is Needed | When Requested |
|---|---|---|---|
| `android.permission.POST_NOTIFICATIONS` | Yes | Show habit reminders, focus timer notifications, and streak nudges on Android 13+. | Requested only when the user creates their first reminder or taps Check/Test in Reliability Check. Never on first launch. |
| `android.permission.SCHEDULE_EXACT_ALARM` | Yes | Deliver user-configured reminders and alarm-style reminders on time on Android 12+. If denied, Abhyas falls back gracefully to inexact delivery. | Requested only when the user enables exact or alarm-style delivery or taps Fix in Reliability Check. |
| `android.permission.RECEIVE_BOOT_COMPLETED` | Yes | Restore the 7-day rolling reminder schedule after device reboot, app update, time change, or timezone change. | Automatic OS broadcast receiver. |
| `USE_EXACT_ALARM` | **No** | Not used — Abhyas is a habit/study tracker, not a system clock app, so `SCHEDULE_EXACT_ALARM` with inexact fallback is used for Play Store compliance. | — |
| `USE_FULL_SCREEN_INTENT` | **No** | Not used — avoids Play Store calling/alarm policy restrictions; alarm-style reminders use a high-importance channel with `AudioAttributes.USAGE_ALARM` and optional insistent ringing. | — |
| `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` | **No** | Not used — Abhyas opens system battery settings for the user to adjust manually instead of requesting privileged background exemption. | — |
