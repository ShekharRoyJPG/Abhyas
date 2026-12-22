import 'package:drift/drift.dart';

import '../../domain/models/enums.dart';
import '../db/database.dart';

/// Wall-clock timer state surviving app kills and restarts (Sections 5 & 15).
class TimerRepository {
  TimerRepository(this._db);

  final AppDatabase _db;

  Stream<TimerStateRow?> watchTimer(String habitId) {
    return (_db.select(_db.timerStates)
          ..where((t) => t.habitId.equals(habitId)))
        .watchSingleOrNull();
  }

  Stream<TimerStateRow?> watchRunningTimer() {
    return (_db.select(_db.timerStates)
          ..where((t) => t.isRunning.equals(true))
          ..limit(1))
        .watchSingleOrNull();
  }

  Future<TimerStateRow?> getRunningTimer() {
    return (_db.select(_db.timerStates)
          ..where((t) => t.isRunning.equals(true))
          ..limit(1))
        .getSingleOrNull();
  }

  /// Computes live elapsed seconds from wall clock.
  static int elapsedSeconds(TimerStateRow? row, DateTime nowUtc) {
    if (row == null) return 0;
    if (!row.isRunning || row.startedAtUtc == null) {
      return row.accumulatedSeconds;
    }
    final delta = (nowUtc.millisecondsSinceEpoch - row.startedAtUtc!) ~/ 1000;
    return row.accumulatedSeconds + (delta < 0 ? 0 : delta);
  }

  Future<void> startOrResume(
    String habitId, {
    PomodoroPhase? pomodoroPhase,
  }) async {
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    await _db.transaction(() async {
      // Ensure only one timer runs at a time (Section 15).
      final running = await getRunningTimer();
      if (running != null && running.habitId != habitId) {
        await pause(running.habitId);
      }

      final current = await (_db.select(_db.timerStates)
            ..where((t) => t.habitId.equals(habitId)))
          .getSingleOrNull();

      await _db.into(_db.timerStates).insertOnConflictUpdate(
            TimerStatesCompanion(
              habitId: Value(habitId),
              startedAtUtc: Value(nowMs),
              accumulatedSeconds: Value(current?.accumulatedSeconds ?? 0),
              isRunning: const Value(true),
              pomodoroPhase: Value(pomodoroPhase ?? current?.pomodoroPhase),
              pomodoroCompletedCycles:
                  Value(current?.pomodoroCompletedCycles ?? 0),
            ),
          );
    });
  }

  Future<int> pause(String habitId) async {
    final current = await (_db.select(_db.timerStates)
          ..where((t) => t.habitId.equals(habitId)))
        .getSingleOrNull();
    if (current == null) return 0;

    final total = elapsedSeconds(current, DateTime.now().toUtc());
    await _db.into(_db.timerStates).insertOnConflictUpdate(
          TimerStatesCompanion(
            habitId: Value(habitId),
            startedAtUtc: const Value(null),
            accumulatedSeconds: Value(total),
            isRunning: const Value(false),
            pomodoroPhase: Value(current.pomodoroPhase),
            pomodoroCompletedCycles: Value(current.pomodoroCompletedCycles),
          ),
        );
    return total;
  }

  Future<void> reset(String habitId) async {
    await (_db.delete(_db.timerStates)
          ..where((t) => t.habitId.equals(habitId)))
        .go();
  }

  Future<void> completePomodoroCycle(String habitId) async {
    final current = await (_db.select(_db.timerStates)
          ..where((t) => t.habitId.equals(habitId)))
        .getSingleOrNull();
    final nextCycles = (current?.pomodoroCompletedCycles ?? 0) + 1;
    await _db.into(_db.timerStates).insertOnConflictUpdate(
          TimerStatesCompanion(
            habitId: Value(habitId),
            startedAtUtc: const Value(null),
            accumulatedSeconds: const Value(0),
            isRunning: const Value(false),
            pomodoroPhase: const Value(PomodoroPhase.work),
            pomodoroCompletedCycles: Value(nextCycles),
          ),
        );
  }
}
