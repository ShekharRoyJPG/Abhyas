import '../models/enums.dart';
import '../models/habit.dart';
import '../models/streak_rule.dart';
import 'schedule_engine.dart';

class FreezeLedgerResult {
  const FreezeLedgerResult({
    required this.balance,
    required this.progressTowardNext,
    required this.resolvedLogsByDate,
    required this.downgradedDateKeys,
  });

  final int balance;
  final int progressTowardNext;
  final Map<String, HabitLog> resolvedLogsByDate;
  final List<String> downgradedDateKeys;
}

/// Pure-Dart freeze-token ledger replayed deterministically from logs (Section 6).
///
/// Two devices overspending simultaneously are resolved cleanly because any
/// freeze beyond the earned balance is downgraded to [LogStatus.skipped].
abstract final class FreezeLedger {
  static FreezeLedgerResult replay({
    required Habit habit,
    required List<HabitLog> logs,
    required StreakRule rule,
  }) {
    final sorted = [...logs]..sort((a, b) => a.dateKey.compareTo(b.dateKey));
    final resolved = <String, HabitLog>{};
    final downgraded = <String>[];

    var earnedCounter = 0;
    var balance = 0;

    for (final log in sorted) {
      if (log.status == LogStatus.frozen) {
        if (balance > 0) {
          balance -= 1;
          resolved[log.dateKey] = log;
        } else {
          downgraded.add(log.dateKey);
          resolved[log.dateKey] = log.copyWith(status: LogStatus.skipped);
        }
        continue;
      }

      resolved[log.dateKey] = log;

      if (log.status == LogStatus.normal &&
          ScheduleEngine.isLogComplete(habit, log) &&
          rule.freezeEarnEveryNCompletions > 0 &&
          rule.freezeMaxBalance > 0) {
        earnedCounter += 1;
        if (earnedCounter >= rule.freezeEarnEveryNCompletions) {
          earnedCounter = 0;
          if (balance < rule.freezeMaxBalance) {
            balance += 1;
          }
        }
      }
    }

    return FreezeLedgerResult(
      balance: balance,
      progressTowardNext: earnedCounter,
      resolvedLogsByDate: resolved,
      downgradedDateKeys: downgraded,
    );
  }
}
