// Pure Dart domain enums for Habit Tracker.
//
// Kept free of Flutter imports so domain engines remain pure Dart.

/// All 13 tracking modes defined in Section 17.2.
enum TrackingMode {
  checkbox,
  count,
  limit,
  timer,
  timeRange,
  pomodoro,
  measurement,
  rating,
  checklist,
  choice,
  text,
  quit,
  linked,
}

/// Whether a numeric/timer goal requires at least or at most the target.
enum GoalDirection {
  atLeast,
  atMost,
}

/// Schedule recurrence kind for a habit version.
enum ScheduleKind {
  daily,
  weekdays,
  timesPerWeek,
  timesPerMonth,
  everyNDays,
  specificDates,
}

/// Persisted status of a [HabitLog] row.
enum LogStatus {
  normal,
  skipped,
  frozen,
}

/// Theme mode including pure-black AMOLED.
enum AppThemeMode {
  system,
  light,
  dark,
  amoled,
}

/// Card density on Today and Habits screens.
enum CardStyle {
  compact,
  expanded,
}

/// Dashboard / Today layout mode.
enum ViewMode {
  list,
  grid,
}

/// Grouping mode on Today.
enum HabitGroupBy {
  none,
  category,
  timeOfDay,
}

/// Chapter progress status (Section 17.3).
enum ChapterStatus {
  notStarted,
  learning,
  done,
  revised,
  mastered,
}

/// Error notebook mistake categories (Section 17.3).
enum MistakeType {
  conceptGap,
  sillyError,
  timePressure,
  guess,
  calculation,
}

/// Study time-session block tag (Section 17.3).
enum SessionBlockTag {
  day,
  night,
  custom,
}

/// Active timer pomodoro phase.
enum PomodoroPhase {
  work,
  shortBreak,
  longBreak,
}

/// Delivery style per reminder (Abhyas Section 8).
enum ReminderStyle {
  notification,
  alarm,
  nudge,
}

/// Guided period review cadence (Section 17.10).
enum ReviewPeriodType {
  weekly,
  monthly,
}
