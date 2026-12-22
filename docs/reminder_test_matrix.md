# Reminder Reliability Test Matrix — Abhyas

| Scenario | Expected Behavior | Emulator Result | Real Device Result |
|---|---|---|---|
| App swiped away from recents | 60s scheduled reminder rings; tapping Done/Skip/Snooze updates SQLite + widgets in background | Pending manual run | Pending manual run |
| Device reboot | `ScheduledNotificationBootReceiver` + launch/resume rebuilds 7-day window | Pending manual run | Pending manual run |
| Doze mode (`adb shell dumpsys deviceidle force-idle`) | Exact alarm (when granted) or inexact fallback delivers reminder | Pending manual run | Pending manual run |
| Airplane mode | Offline local scheduling & check-in actions work with zero network | Pending manual run | Pending manual run |
| Do Not Disturb (DND) on | Informational note shown; alarm-channel `USAGE_ALARM` audio respects user DND overrides | Pending manual run | Pending manual run |
| Timezone / manual clock change | `TIMEZONE_CHANGED` / `TIME_SET` + app resume rebuilds 7-day rolling window | Pending manual run | Pending manual run |
| Notification permission revoked | Reliability Check flags **Notifications allowed -> Needs attention**; Today shows dismissible nudge if user has reminders | Pending manual run | Pending manual run |
| Exact alarm permission revoked | Reliability Check notes exact alarms optional & inexact fallback active; app never crashes | Pending manual run | Pending manual run |
| Aggressive OEM ROM (Xiaomi/HyperOS, Realme, Samsung) | Reliability Check opens OEM background/autostart settings with fallback to app details & saves user confirmation | Pending manual run | Pending manual run |
