import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/models/habit.dart';
import '../db/database.dart';
import '../db/database_provider.dart';
import 'category_repository.dart';
import 'doubt_and_mock_alert_repository.dart';
import 'habit_repository.dart';
import 'log_repository.dart';
import 'period_review_repository.dart';
import 'planner_repository.dart';
import 'reminder_health_repository.dart';
import 'settings_repository.dart';
import 'study_repository.dart';
import 'test_repository.dart';
import 'timer_repository.dart';
import 'workout_repository.dart';

final habitRepositoryProvider = Provider<HabitRepository>((ref) {
  return HabitRepository(ref.watch(appDatabaseProvider));
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepository(ref.watch(appDatabaseProvider));
});

final logRepositoryProvider = Provider<LogRepository>((ref) {
  return LogRepository(ref.watch(appDatabaseProvider));
});

final timerRepositoryProvider = Provider<TimerRepository>((ref) {
  return TimerRepository(ref.watch(appDatabaseProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(appDatabaseProvider));
});

final periodReviewRepositoryProvider = Provider<PeriodReviewRepository>((ref) {
  return PeriodReviewRepository(ref.watch(appDatabaseProvider));
});

final studyRepositoryProvider = Provider<StudyRepository>((ref) {
  return StudyRepository(ref.watch(appDatabaseProvider));
});

final testRepositoryProvider = Provider<TestRepository>((ref) {
  return TestRepository(ref.watch(appDatabaseProvider));
});

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  return WorkoutRepository(ref.watch(appDatabaseProvider));
});

final plannerRepositoryProvider = Provider<PlannerRepository>((ref) {
  return PlannerRepository(ref.watch(appDatabaseProvider));
});

final reminderHealthRepositoryProvider =
    Provider<ReminderHealthRepository>((ref) {
  return ReminderHealthRepository(ref.watch(appDatabaseProvider));
});

final doubtAndMockAlertRepositoryProvider =
    Provider<DoubtAndMockAlertRepository>((ref) {
  return DoubtAndMockAlertRepository(ref.watch(appDatabaseProvider));
});

final studyDoubtsProvider = StreamProvider<List<StudyDoubtRow>>((ref) {
  return ref.watch(doubtAndMockAlertRepositoryProvider).watchDoubts();
});

final priorityMockAlertsProvider =
    StreamProvider<List<PriorityMockAlertRow>>((ref) {
  return ref
      .watch(doubtAndMockAlertRepositoryProvider)
      .watchPriorityMockAlerts();
});

final activeHabitsProvider = StreamProvider<List<Habit>>((ref) {
  return ref.watch(habitRepositoryProvider).watchActiveHabits();
});

final categoriesProvider = StreamProvider<List<Category>>((ref) {
  return ref.watch(categoryRepositoryProvider).watchCategories();
});

final appSettingsProvider = StreamProvider<AppSettings>((ref) {
  return ref.watch(settingsRepositoryProvider).watchSettings();
});

final logsForDateProvider =
    StreamProvider.family<Map<String, HabitLog>, String>((ref, dateKey) {
  return ref.watch(logRepositoryProvider).watchLogsForDate(dateKey);
});

final logsForHabitProvider =
    StreamProvider.family<List<HabitLog>, String>((ref, habitId) {
  return ref.watch(logRepositoryProvider).watchLogsForHabit(habitId);
});

final allLogsProvider = StreamProvider<List<HabitLog>>((ref) {
  return ref.watch(logRepositoryProvider).watchAllLogs();
});

final subjectsProvider = StreamProvider<List<SubjectRow>>((ref) {
  return ref.watch(studyRepositoryProvider).watchSubjects();
});

final allChaptersProvider = StreamProvider<List<ChapterRow>>((ref) {
  return ref.watch(studyRepositoryProvider).watchAllChapters();
});

final timeSessionsProvider = StreamProvider<List<TimeSessionRow>>((ref) {
  return ref.watch(studyRepositoryProvider).watchTimeSessions();
});

final testAttemptsProvider = StreamProvider<List<TestAttemptRow>>((ref) {
  return ref.watch(testRepositoryProvider).watchTestAttempts();
});

final errorNotesProvider = StreamProvider<List<ErrorNoteRow>>((ref) {
  return ref.watch(testRepositoryProvider).watchErrorNotes();
});

final exercisesProvider = StreamProvider<List<ExerciseRow>>((ref) {
  return ref.watch(workoutRepositoryProvider).watchExercises();
});

final workoutsProvider = StreamProvider<List<WorkoutSessionRow>>((ref) {
  return ref.watch(workoutRepositoryProvider).watchWorkouts();
});

final allSetsProvider = StreamProvider<List<SetEntryRow>>((ref) {
  return ref.watch(workoutRepositoryProvider).watchAllSets();
});

final primaryExamGoalProvider = StreamProvider<ExamGoalRow?>((ref) {
  return ref.watch(plannerRepositoryProvider).watchPrimaryExamGoal();
});

final examPhasesProvider = StreamProvider<List<ExamPhaseRow>>((ref) {
  return ref.watch(plannerRepositoryProvider).watchPhases();
});

final timeBlocksProvider = StreamProvider<List<TimeBlockRow>>((ref) {
  return ref.watch(plannerRepositoryProvider).watchTimeBlocks();
});

final timerStateProvider =
    StreamProvider.family<TimerStateRow?, String>((ref, habitId) {
  return ref.watch(timerRepositoryProvider).watchTimer(habitId);
});

final runningTimerProvider = StreamProvider<TimerStateRow?>((ref) {
  return ref.watch(timerRepositoryProvider).watchRunningTimer();
});
