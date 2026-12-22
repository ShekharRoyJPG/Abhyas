import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/db/database.dart';
import '../../../data/repositories/repositories_provider.dart';
import '../../../data/repositories/timer_repository.dart';
import '../../../domain/models/enums.dart';
import '../../../domain/models/habit.dart';
import 'check_in_dialogs.dart';

/// Isolated ticking timer/pomodoro control (Section 13: only this widget ticks).
class HabitTimerControl extends ConsumerStatefulWidget {
  const HabitTimerControl({
    super.key,
    required this.habit,
    required this.dateKey,
    required this.loggedValue,
    required this.onLogSeconds,
    required this.onLogPomodoroCycle,
  });

  final Habit habit;
  final String dateKey;
  final double loggedValue;
  final ValueChanged<int> onLogSeconds;
  final VoidCallback onLogPomodoroCycle;

  @override
  ConsumerState<HabitTimerControl> createState() => _HabitTimerControlState();
}

class _HabitTimerControlState extends ConsumerState<HabitTimerControl> {
  Timer? _ticker;
  int _liveSeconds = 0;

  bool get _isPomodoro => widget.habit.trackingMode == TrackingMode.pomodoro;

  void _syncTicker(TimerStateRow? row) {
    final running = row?.isRunning ?? false;
    final nextSec = TimerRepository.elapsedSeconds(row, DateTime.now().toUtc());
    if (_liveSeconds != nextSec) {
      _liveSeconds = nextSec;
    }

    if (running && _ticker == null) {
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        final current = ref.read(timerStateProvider(widget.habit.id)).asData?.value;
        setState(() {
          _liveSeconds =
              TimerRepository.elapsedSeconds(current, DateTime.now().toUtc());
        });
      });
    } else if (!running && _ticker != null) {
      _ticker?.cancel();
      _ticker = null;
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _toggleTimer(TimerStateRow? current) async {
    final repo = ref.read(timerRepositoryProvider);
    if (current?.isRunning == true) {
      final elapsed = await repo.pause(widget.habit.id);
      if (!_isPomodoro && elapsed > 0) {
        widget.onLogSeconds(elapsed);
      }
      return;
    }

    final running = await repo.getRunningTimer();
    if (running != null && running.habitId != widget.habit.id) {
      if (!mounted) return;
      final habits = ref.read(activeHabitsProvider).asData?.value ?? const [];
      final runningName = habits
          .where((h) => h.id == running.habitId)
          .map((h) => h.name)
          .firstOrNull ?? 'Current timer';
      final confirmed = await showSwitchTimerDialog(
        context,
        runningHabitName: runningName,
        nextHabitName: widget.habit.name,
      );
      if (!confirmed) return;
    }

    await repo.startOrResume(
      widget.habit.id,
      pomodoroPhase: _isPomodoro ? PomodoroPhase.work : null,
    );
  }

  Future<void> _resetTimer() async {
    await ref.read(timerRepositoryProvider).reset(widget.habit.id);
    if (mounted) {
      setState(() => _liveSeconds = 0);
    }
  }

  static String _formatDuration(int totalSeconds) {
    final m = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final row = ref.watch(timerStateProvider(widget.habit.id)).asData?.value;
    _syncTicker(row);

    final isRunning = row?.isRunning ?? false;
    final targetSec = _isPomodoro
        ? 25 * 60
        : (widget.habit.targetValue > 0 ? widget.habit.targetValue.round() : 1500);
    final displaySec = _isPomodoro
        ? (targetSec - _liveSeconds).clamp(0, targetSec)
        : (_liveSeconds > 0 ? _liveSeconds : widget.loggedValue.round());
    final progress = targetSec > 0
        ? ((_isPomodoro ? _liveSeconds : displaySec) / targetSec).clamp(0.0, 1.0)
        : 0.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 34,
          height: 34,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 3,
              ),
              IconButton(
                padding: EdgeInsets.zero,
                iconSize: 18,
                tooltip: isRunning ? 'Pause' : 'Start',
                onPressed: () => _toggleTimer(row),
                icon: Icon(isRunning ? Icons.pause : Icons.play_arrow),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          _formatDuration(displaySec),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
        ),
        if (_isPomodoro) ...[
          const SizedBox(width: 6),
          ActionChip(
            label: Text('${widget.loggedValue.round()}/${widget.habit.targetValue.round()}'),
            tooltip: 'Complete Pomodoro cycle',
            onPressed: () async {
              await ref
                  .read(timerRepositoryProvider)
                  .completePomodoroCycle(widget.habit.id);
              widget.onLogPomodoroCycle();
            },
          ),
        ],
        if (_liveSeconds > 0 || isRunning)
          IconButton(
            iconSize: 18,
            tooltip: 'Reset timer',
            onPressed: _resetTimer,
            icon: const Icon(Icons.refresh),
          ),
      ],
    );
  }
}
