import 'package:drift/drift.dart';
import '../../domain/models/enums.dart';
import 'converters.dart';

/// Sync metadata columns shared by every synced table (Section 5).
mixin SyncColumns on Table {
  TextColumn get id => text()();
  IntColumn get updatedAt => integer()();
  IntColumn get deletedAt => integer().nullable()();
  TextColumn get deviceId => text()();

  /// Local-only dirty flag; never serialized to Firestore.
  BoolColumn get isDirty => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Categories / Pillars (Sections 5 & 17.3).
@DataClassName('CategoryRow')
class Categories extends Table with SyncColumns {
  TextColumn get name => text()();
  IntColumn get colorValue => integer()();
  TextColumn get iconKey => text()();
  RealColumn get sortOrder => real().withDefault(const Constant(0.0))();
  RealColumn get weight => real().withDefault(const Constant(1.0))();
}

/// Habits supporting all 13 tracking modes (Sections 5 & 17.2–17.3).
@DataClassName('HabitRow')
class Habits extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get iconKey => text()();
  IntColumn get colorValue => integer()();
  TextColumn get categoryId =>
      text().nullable().references(Categories, #id, onDelete: KeyAction.setNull)();
  TextColumn get tags =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();

  TextColumn get trackingMode => textEnum<TrackingMode>()
      .withDefault(const Constant('checkbox'))();
  TextColumn get goalDirection => textEnum<GoalDirection>()
      .withDefault(const Constant('atLeast'))();
  RealColumn get targetValue => real().withDefault(const Constant(1.0))();
  TextColumn get unit => text().nullable()();
  TextColumn get quickIncrements =>
      text().map(const DoubleListConverter()).withDefault(const Constant('[1.0]'))();

  /// JSON list of schedule versions:
  /// `{effectiveFrom, kind, weekdaysMask, timesPerWeek, timesPerMonth, everyNDays}`.
  TextColumn get scheduleVersionsJson =>
      text().withDefault(const Constant('[]'))();

  TextColumn get startDate => text()();
  TextColumn get endDate => text().nullable()();
  TextColumn get pausedFrom => text().nullable()();
  TextColumn get pausedUntil => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  /// JSON list of `{id, minutesSinceMidnight, daysMask?, smart, enabled}`.
  TextColumn get remindersJson => text().withDefault(const Constant('[]'))();

  /// Optional JSON override for streak rules.
  TextColumn get streakRuleOverrideJson => text().nullable()();

  RealColumn get sortOrder => real().withDefault(const Constant(0.0))();

  // Section 17.3 & 17.10 additions
  TextColumn get checklistItemsJson => text().nullable()();
  TextColumn get choiceOptionsJson => text().nullable()();
  IntColumn get ratingScale => integer().withDefault(const Constant(5))();
  TextColumn get measurementRangeJson => text().nullable()();
  IntColumn get monthlyGoalDays => integer().nullable()();
  TextColumn get minimumVersionJson => text().nullable()();
  TextColumn get cue => text().nullable()();
  TextColumn get followOnHabitId => text().nullable()();
  TextColumn get linkedSourcesJson => text().nullable()();
}

/// Daily habit logs; deterministic id = `habitId_yyyyMMdd` (Sections 5 & 17.3).
@DataClassName('HabitLogRow')
class HabitLogs extends Table with SyncColumns {
  TextColumn get habitId =>
      text().references(Habits, #id, onDelete: KeyAction.cascade)();
  TextColumn get dateKey => text()();
  RealColumn get value => real().withDefault(const Constant(0.0))();
  TextColumn get status => textEnum<LogStatus>()
      .withDefault(const Constant('normal'))();
  RealColumn get targetSnapshot => real().withDefault(const Constant(1.0))();
  TextColumn get directionSnapshot => textEnum<GoalDirection>()
      .withDefault(const Constant('atLeast'))();
  TextColumn get note => text().nullable()();
  IntColumn get mood => integer().nullable()();
  IntColumn get completedAt => integer().nullable()();

  // Section 17.3 additions
  TextColumn get checklistStateJson => text().nullable()();
  TextColumn get choiceKey => text().nullable()();
  TextColumn get textValue => text().nullable()();
  IntColumn get rating => integer().nullable()();
}

/// Synced application settings (single record `id = 'app'`, Sections 5 & 17.4).
@DataClassName('AppSettingsRow')
class AppSettingsTable extends Table with SyncColumns {
  @override
  String get tableName => 'app_settings';

  // Appearance
  TextColumn get themeMode => textEnum<AppThemeMode>()
      .withDefault(const Constant('dark'))();
  IntColumn get accentColor => integer().withDefault(const Constant(0xFF8B5CF6))();
  IntColumn get primaryColor => integer().nullable()();
  IntColumn get backgroundColorOverride => integer().nullable()();
  TextColumn get fontFamilyKey => text().withDefault(const Constant('inter'))();
  RealColumn get textScale => real().withDefault(const Constant(1.0))();
  TextColumn get cardStyle => textEnum<CardStyle>()
      .withDefault(const Constant('expanded'))();
  RealColumn get cornerRadius => real().withDefault(const Constant(16.0))();
  TextColumn get defaultViewMode => textEnum<ViewMode>()
      .withDefault(const Constant('list'))();
  TextColumn get groupBy => textEnum<HabitGroupBy>()
      .withDefault(const Constant('none'))();

  // Behavior
  IntColumn get weekStartsOn => integer().withDefault(const Constant(DateTime.monday))();
  IntColumn get dayRolloverHour => integer().withDefault(const Constant(4))();
  IntColumn get backfillWindowDays => integer().withDefault(const Constant(0))();
  BoolColumn get haptics => boolean().withDefault(const Constant(true))();
  BoolColumn get reduceMotion => boolean().withDefault(const Constant(false))();

  // Streak defaults
  IntColumn get allowedRestDaysPerWeek => integer().withDefault(const Constant(0))();
  IntColumn get freezeEarnEveryNCompletions => integer().withDefault(const Constant(7))();
  IntColumn get freezeMaxBalance => integer().withDefault(const Constant(2))();
  BoolColumn get autoPromptFreeze => boolean().withDefault(const Constant(true))();
  RealColumn get perfectDayThreshold => real().withDefault(const Constant(0.80))();
  BoolColumn get partialCreditScoring => boolean().withDefault(const Constant(false))();

  // Notifications
  IntColumn get quietHoursStart => integer().nullable()();
  IntColumn get quietHoursEnd => integer().nullable()();
  IntColumn get eveningNudgeTime => integer().nullable()();
  IntColumn get weeklyReviewDay => integer().withDefault(const Constant(DateTime.sunday))();
  IntColumn get weeklyReviewTime => integer().withDefault(const Constant(1200))();
  IntColumn get defaultSnoozeMinutes => integer().withDefault(const Constant(10))();

  // Desktop
  BoolColumn get closeToTray => boolean().withDefault(const Constant(true))();
  BoolColumn get launchAtStartup => boolean().withDefault(const Constant(false))();
  TextColumn get shortcutOverridesJson => text().withDefault(const Constant('{}'))();

  // Dashboard & optional gamification
  TextColumn get dashboardLayoutJson => text().withDefault(const Constant('[]'))();
  BoolColumn get pointsAndBadgesEnabled => boolean().withDefault(const Constant(false))();
}

/// Subjects for syllabus & study-hour tracking (Section 17.3).
@DataClassName('SubjectRow')
class Subjects extends Table with SyncColumns {
  TextColumn get name => text()();
  IntColumn get colorValue => integer()();
  RealColumn get annualHourGoal => real().withDefault(const Constant(0.0))();
  RealColumn get monthlyHourGoal => real().withDefault(const Constant(0.0))();
  TextColumn get focusNote => text().nullable()();
  RealColumn get sortOrder => real().withDefault(const Constant(0.0))();
}

/// Chapters within a [Subjects] row (Section 17.3).
@DataClassName('ChapterRow')
class Chapters extends Table with SyncColumns {
  TextColumn get subjectId =>
      text().references(Subjects, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get status => textEnum<ChapterStatus>()
      .withDefault(const Constant('notStarted'))();
  IntColumn get doneAt => integer().nullable()();
  IntColumn get revisionCount => integer().withDefault(const Constant(0))();
  IntColumn get nextRevisionAt => integer().nullable()();
  RealColumn get sortOrder => real().withDefault(const Constant(0.0))();
}

/// Midnight-safe time sessions feeding habits & subjects (Section 17.3).
@DataClassName('TimeSessionRow')
class TimeSessions extends Table with SyncColumns {
  TextColumn get habitId =>
      text().nullable().references(Habits, #id, onDelete: KeyAction.setNull)();
  TextColumn get dateKey => text()();
  IntColumn get startAt => integer()();
  IntColumn get endAt => integer()();
  IntColumn get breakMinutes => integer().withDefault(const Constant(0))();
  IntColumn get netSeconds => integer().withDefault(const Constant(0))();
  TextColumn get subjectId =>
      text().nullable().references(Subjects, #id, onDelete: KeyAction.setNull)();
  TextColumn get blockTag => textEnum<SessionBlockTag>()
      .withDefault(const Constant('day'))();
  IntColumn get focusRating => integer().nullable()();
  BoolColumn get dnd => boolean().withDefault(const Constant(false))();
  IntColumn get pomodoros => integer().withDefault(const Constant(0))();
  TextColumn get note => text().nullable()();
}

/// Mock test attempts (Section 17.3).
@DataClassName('TestAttemptRow')
class TestAttempts extends Table with SyncColumns {
  TextColumn get dateKey => text()();
  TextColumn get platformName => text()();
  TextColumn get examTier => text()();
  TextColumn get sectionsJson => text().withDefault(const Constant('[]'))();
  RealColumn get total => real().withDefault(const Constant(0.0))();
  RealColumn get maxScore => real().withDefault(const Constant(0.0))();
  RealColumn get scorePercent => real().withDefault(const Constant(0.0))();
  RealColumn get accuracyPercent => real().withDefault(const Constant(0.0))();
  RealColumn get percentile => real().nullable()();
  TextColumn get topLeak => text().nullable()();
  TextColumn get actionItemsJson =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();
}

/// Error Notebook entries (Section 17.3).
@DataClassName('ErrorNoteRow')
class ErrorNotes extends Table with SyncColumns {
  TextColumn get testId =>
      text().nullable().references(TestAttempts, #id, onDelete: KeyAction.setNull)();
  TextColumn get subjectId =>
      text().references(Subjects, #id, onDelete: KeyAction.cascade)();
  TextColumn get topic => text()();
  TextColumn get mistakeType => textEnum<MistakeType>()
      .withDefault(const Constant('conceptGap'))();
  TextColumn get note => text()();
  BoolColumn get resolved => boolean().withDefault(const Constant(false))();
  TextColumn get revisitOn => text().nullable()();
}

/// Gym exercises for 1RM progressive overload tracking (Section 17.3).
@DataClassName('ExerciseRow')
class Exercises extends Table with SyncColumns {
  TextColumn get name => text()();
  RealColumn get startKg => real().withDefault(const Constant(0.0))();
  RealColumn get goal1Rm => real().withDefault(const Constant(0.0))();
  RealColumn get sortOrder => real().withDefault(const Constant(0.0))();
}

/// Gym workout sessions (Section 17.3).
@DataClassName('WorkoutSessionRow')
class WorkoutSessions extends Table with SyncColumns {
  TextColumn get dateKey => text()();
  TextColumn get splitKey => text()();
  IntColumn get durationMinutes => integer().withDefault(const Constant(0))();
  IntColumn get energy => integer().nullable()();
  TextColumn get notes => text().nullable()();
}

/// Individual sets inside a [WorkoutSessions] row (Section 17.3).
@DataClassName('SetEntryRow')
class SetEntries extends Table with SyncColumns {
  TextColumn get workoutSessionId =>
      text().references(WorkoutSessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get exerciseId =>
      text().references(Exercises, #id, onDelete: KeyAction.cascade)();
  RealColumn get weightKg => real()();
  IntColumn get reps => integer()();
  RealColumn get rpe => real().nullable()();
  RealColumn get sortOrder => real().withDefault(const Constant(0.0))();
}

/// Target exam metadata & global daily goals (Section 17.3).
@DataClassName('ExamGoalRow')
class ExamGoals extends Table with SyncColumns {
  TextColumn get examName => text()();
  TextColumn get examDate => text()();
  RealColumn get dailyStudyHoursGoal => real().withDefault(const Constant(8.0))();
  RealColumn get nightStudyHoursGoal => real().withDefault(const Constant(3.5))();
}

/// Preparation phases (e.g. Foundation, Practice, Revision, Section 17.3 & 17.5).
@DataClassName('ExamPhaseRow')
class ExamPhases extends Table with SyncColumns {
  TextColumn get examGoalId =>
      text().references(ExamGoals, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get startDate => text()();
  TextColumn get endDate => text()();
  TextColumn get targetPresetJson => text().nullable()();
}

/// Daily time-block blueprint items (Section 17.3 & 17.6).
@DataClassName('TimeBlockRow')
class TimeBlocks extends Table with SyncColumns {
  IntColumn get startMinutes => integer()();
  IntColumn get endMinutes => integer()();
  TextColumn get title => text()();
  TextColumn get ruleText => text().nullable()();
  TextColumn get linkedHabitId =>
      text().nullable().references(Habits, #id, onDelete: KeyAction.setNull)();
  IntColumn get daysMask => integer().withDefault(const Constant(127))();
  RealColumn get sortOrder => real().withDefault(const Constant(0.0))();
}

/// Guided weekly/monthly review notes (Section 17.10).
@DataClassName('PeriodReviewRow')
class PeriodReviews extends Table with SyncColumns {
  TextColumn get periodType => textEnum<ReviewPeriodType>()
      .withDefault(const Constant('weekly'))();
  TextColumn get periodKey => text()();
  TextColumn get wins => text().nullable()();
  TextColumn get leaks => text().nullable()();
  TextColumn get nextFocus => text().nullable()();
}

/// User-saved personal habit templates (Section 11).
@DataClassName('HabitTemplateRow')
class HabitTemplates extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get payloadJson => text()();
}

// ---------------------------------------------------------------------------
// Device-local only tables (never synced, Section 5)
// ---------------------------------------------------------------------------

/// Local device metadata, window bounds, permission state, backup timestamp.
@DataClassName('DeviceStateRow')
class DeviceStateTable extends Table {
  @override
  String get tableName => 'device_state';

  TextColumn get id => text()();
  TextColumn get deviceId => text()();
  RealColumn get windowX => real().nullable()();
  RealColumn get windowY => real().nullable()();
  RealColumn get windowWidth => real().nullable()();
  RealColumn get windowHeight => real().nullable()();
  TextColumn get notificationPermissionState =>
      text().withDefault(const Constant('unknown'))();
  IntColumn get lastAutoBackupAt => integer().nullable()();
  TextColumn get userName => text().withDefault(const Constant(''))();
  BoolColumn get hasSeenTutorial => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Per-collection sync cursors (never synced).
@DataClassName('SyncCursorRow')
class SyncCursors extends Table {
  TextColumn get collectionName => text()();
  IntColumn get lastSyncedUpdatedAt => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {collectionName};
}

/// Active timer state surviving app kills/restarts (Section 5).
@DataClassName('TimerStateRow')
class TimerStates extends Table {
  TextColumn get habitId =>
      text().references(Habits, #id, onDelete: KeyAction.cascade)();
  IntColumn get startedAtUtc => integer().nullable()();
  IntColumn get accumulatedSeconds => integer().withDefault(const Constant(0))();
  BoolColumn get isRunning => boolean().withDefault(const Constant(false))();
  TextColumn get pomodoroPhase => textEnum<PomodoroPhase>().nullable()();
  IntColumn get pomodoroCompletedCycles => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {habitId};
}

/// Local-only 60-second reminder health test log (last 30 entries, never synced).
@DataClassName('ReminderHealthLogRow')
class ReminderHealthLogs extends Table {
  TextColumn get id => text()();
  IntColumn get scheduledAtUtc => integer()();
  IntColumn get checkedAtUtc => integer()();
  IntColumn get notificationId => integer()();
  BoolColumn get deliveredByOs => boolean().withDefault(const Constant(false))();
  BoolColumn get userConfirmed => boolean().nullable()();
  TextColumn get note => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Study doubts with optional photo, daily reminder time, and solved checkbox.
@DataClassName('StudyDoubtRow')
class StudyDoubts extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get details => text().nullable()();
  TextColumn get imagePath => text().nullable()();
  IntColumn get reminderMinutes => integer().withDefault(const Constant(1200))();
  BoolColumn get isSolved => boolean().withDefault(const Constant(false))();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  IntColumn get deletedAt => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Priority mock test reminders with Silent vs Alarm mode and Every Day vs Specific Days.
@DataClassName('PriorityMockAlertRow')
class PriorityMockAlerts extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  IntColumn get reminderMinutes => integer().withDefault(const Constant(540))();
  IntColumn get daysMask => integer().nullable()();
  BoolColumn get isAlarmMode => boolean().withDefault(const Constant(false))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  IntColumn get updatedAtUtc => integer()();
  IntColumn get deletedAt => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
