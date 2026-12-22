import 'enums.dart';

/// Midnight-safe study or focus session (Section 17.3 & 17.7).
class TimeSession {
  const TimeSession({
    required this.id,
    this.habitId,
    required this.dateKey,
    required this.startAt,
    required this.endAt,
    this.breakMinutes = 0,
    required this.netSeconds,
    this.subjectId,
    this.blockTag = SessionBlockTag.day,
    this.focusRating,
    this.dnd = false,
    this.pomodoros = 0,
    this.note,
  });

  final String id;
  final String? habitId;
  final String dateKey;
  final DateTime startAt;
  final DateTime endAt;
  final int breakMinutes;
  final int netSeconds;
  final String? subjectId;
  final SessionBlockTag blockTag;
  final int? focusRating;
  final bool dnd;
  final int pomodoros;
  final String? note;
}

class Subject {
  const Subject({
    required this.id,
    required this.name,
    required this.colorValue,
    this.annualHourGoal = 0,
    this.monthlyHourGoal = 0,
    this.focusNote,
    this.sortOrder = 0,
  });

  final String id;
  final String name;
  final int colorValue;
  final double annualHourGoal;
  final double monthlyHourGoal;
  final String? focusNote;
  final double sortOrder;
}

class Chapter {
  const Chapter({
    required this.id,
    required this.subjectId,
    required this.name,
    this.status = ChapterStatus.notStarted,
    this.doneAt,
    this.revisionCount = 0,
    this.nextRevisionAt,
    this.sortOrder = 0,
  });

  final String id;
  final String subjectId;
  final String name;
  final ChapterStatus status;
  final int? doneAt;
  final int revisionCount;
  final int? nextRevisionAt;
  final double sortOrder;

  bool get isCompletedOrBeyond =>
      status == ChapterStatus.done ||
      status == ChapterStatus.revised ||
      status == ChapterStatus.mastered;
}

class TestSectionScore {
  const TestSectionScore({
    required this.subjectId,
    required this.score,
    required this.maxScore,
    required this.attempted,
    required this.correct,
    required this.wrong,
    required this.timeSeconds,
  });

  final String subjectId;
  final double score;
  final double maxScore;
  final int attempted;
  final int correct;
  final int wrong;
  final int timeSeconds;
}

class TestAttempt {
  const TestAttempt({
    required this.id,
    required this.dateKey,
    required this.platformName,
    required this.examTier,
    this.sections = const [],
    required this.total,
    required this.maxScore,
    required this.scorePercent,
    required this.accuracyPercent,
    this.percentile,
    this.topLeak,
    this.actionItems = const [],
  });

  final String id;
  final String dateKey;
  final String platformName;
  final String examTier;
  final List<TestSectionScore> sections;
  final double total;
  final double maxScore;
  final double scorePercent;
  final double accuracyPercent;
  final double? percentile;
  final String? topLeak;
  final List<String> actionItems;
}

class Exercise {
  const Exercise({
    required this.id,
    required this.name,
    required this.startKg,
    required this.goal1Rm,
    this.sortOrder = 0,
  });

  final String id;
  final String name;
  final double startKg;
  final double goal1Rm;
  final double sortOrder;
}

class SetEntry {
  const SetEntry({
    required this.id,
    required this.workoutSessionId,
    required this.exerciseId,
    required this.weightKg,
    required this.reps,
    this.rpe,
    this.sortOrder = 0,
  });

  final String id;
  final String workoutSessionId;
  final String exerciseId;
  final double weightKg;
  final int reps;
  final double? rpe;
  final double sortOrder;
}
