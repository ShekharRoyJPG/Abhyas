import 'package:material_ui/material_ui.dart';

/// Full-screen dark-readable reminder alarm UI (Abhyas Section 8).
class ReminderAlarmScreen extends StatelessWidget {
  const ReminderAlarmScreen({
    super.key,
    required this.habitName,
    this.targetSummary,
    this.snoozeMinutes = 10,
    this.onDone,
    this.onSnooze,
  });

  final String habitName;
  final String? targetSummary;
  final int snoozeMinutes;
  final VoidCallback? onDone;
  final VoidCallback? onSnooze;

  @override
  Widget build(BuildContext context) {
    final now = TimeOfDay.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: const Color(0xFF0E1014),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.alarm,
                    color: Color(0xFF5EEAD4),
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'ABHYAS REMINDER ALARM',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: const Color(0xFF5EEAD4),
                          letterSpacing: 1.5,
                        ),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    '$hh:$mm',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: const Color(0xFFEEF0F4),
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    habitName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: const Color(0xFFEEF0F4),
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  if (targetSummary != null && targetSummary!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      targetSummary!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF9BA3B3),
                          ),
                    ),
                  ],
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF5EEAD4),
                      foregroundColor: const Color(0xFF04201B),
                      minimumSize: const Size.fromHeight(56),
                    ),
                    onPressed: () {
                      onDone?.call();
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('Done'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFEEF0F4),
                      side: const BorderSide(color: Color(0xFF242834)),
                      minimumSize: const Size.fromHeight(52),
                    ),
                    onPressed: () {
                      onSnooze?.call();
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.snooze),
                    label: Text('Snooze $snoozeMinutes min'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
